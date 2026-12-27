/* _ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE
 * CustomSkyBoxSceneNode::setCityColor(glitch::video::SColor*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34000
 * Address: 0x00473d50  Size: 0x7bc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 34000
 * Status: analysis listing
 */

00473d50 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE>:
  473d50:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  473d54:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  473d58:	e1a06001 	mov	r6, r1
  473d5c:	e58d0008 	str	r0, [sp, #8]
  473d60:	e590316c 	ldr	r3, [r0, #364]
  473d64:	e3530000 	cmp	r3, #0	; 0x0
  473d68:	0a000085 	beq	473f84 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x234>
  473d6c:	e1a01003 	mov	r1, r3
  473d70:	e28d001c 	add	r0, sp, #28	; 0x1c
  473d74:	e5933000 	ldr	r3, [r3]
  473d78:	e1a0e00f 	mov	lr, pc
  473d7c:	e593f0f8 	ldr	pc, [r3, #248]
  473d80:	e59d301c 	ldr	r3, [sp, #28]
  473d84:	e3530000 	cmp	r3, #0	; 0x0
  473d88:	0a000185 	beq	4743a4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x654>
  473d8c:	e1a01003 	mov	r1, r3
  473d90:	e28d0020 	add	r0, sp, #32	; 0x20
  473d94:	e5933000 	ldr	r3, [r3]
  473d98:	e3a02000 	mov	r2, #0	; 0x0
  473d9c:	e1a0e00f 	mov	lr, pc
  473da0:	e593f014 	ldr	pc, [r3, #20]
  473da4:	e59d3020 	ldr	r3, [sp, #32]
  473da8:	e3530000 	cmp	r3, #0	; 0x0
  473dac:	0a000190 	beq	4743f4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6a4>
  473db0:	e5930008 	ldr	r0, [r3, #8]
  473db4:	e3500000 	cmp	r0, #0	; 0x0
  473db8:	e58d0024 	str	r0, [sp, #36]
  473dbc:	0a00010a 	beq	4741ec <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x49c>
  473dc0:	e3a01001 	mov	r1, #1	; 0x1
  473dc4:	ebfc4b9d 	bl	386c40 <__aeabi_uwrite8+0x610>
  473dc8:	e59d0024 	ldr	r0, [sp, #36]
  473dcc:	e3500000 	cmp	r0, #0	; 0x0
  473dd0:	0a000105 	beq	4741ec <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x49c>
  473dd4:	e3a01012 	mov	r1, #18	; 0x12
  473dd8:	e2802014 	add	r2, r0, #20	; 0x14
  473ddc:	e5903010 	ldr	r3, [r0, #16]
  473de0:	eb0b2d6d 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  473de4:	e1a07000 	mov	r7, r0
  473de8:	e5900000 	ldr	r0, [r0]
  473dec:	e3500000 	cmp	r0, #0	; 0x0
  473df0:	0a000175 	beq	4743cc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x67c>
  473df4:	e3a01005 	mov	r1, #5	; 0x5
  473df8:	e3a02000 	mov	r2, #0	; 0x0
  473dfc:	e3e03000 	mvn	r3, #0	; 0x0
  473e00:	eb0b34df 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  473e04:	e59d5020 	ldr	r5, [sp, #32]
  473e08:	e597a004 	ldr	sl, [r7, #4]
  473e0c:	e3550000 	cmp	r5, #0	; 0x0
  473e10:	e080a00a 	add	sl, r0, sl
  473e14:	0a00014e 	beq	474354 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x604>
  473e18:	e5954008 	ldr	r4, [r5, #8]
  473e1c:	e3540000 	cmp	r4, #0	; 0x0
  473e20:	0a000141 	beq	47432c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x5dc>
  473e24:	e5943014 	ldr	r3, [r4, #20]
  473e28:	e2848014 	add	r8, r4, #20	; 0x14
  473e2c:	e3530000 	cmp	r3, #0	; 0x0
  473e30:	0a000151 	beq	47437c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x62c>
  473e34:	e5939008 	ldr	r9, [r3, #8]
  473e38:	e3a05000 	mov	r5, #0	; 0x0
  473e3c:	e5983004 	ldr	r3, [r8, #4]
  473e40:	e59f25d4 	ldr	r2, [pc, #1492]	; 47441c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6cc>
  473e44:	e0899003 	add	r9, r9, r3
  473e48:	e59f35d0 	ldr	r3, [pc, #1488]	; 474420 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6d0>
  473e4c:	e08f3003 	add	r3, pc, r3
  473e50:	e58d300c 	str	r3, [sp, #12]
  473e54:	e59f35c8 	ldr	r3, [pc, #1480]	; 474424 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6d4>
  473e58:	e58d2004 	str	r2, [sp, #4]
  473e5c:	e08f3003 	add	r3, pc, r3
  473e60:	e58d3010 	str	r3, [sp, #16]
  473e64:	e59f35bc 	ldr	r3, [pc, #1468]	; 474428 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6d8>
  473e68:	e08f3003 	add	r3, pc, r3
  473e6c:	e58d3014 	str	r3, [sp, #20]
  473e70:	e59f35b4 	ldr	r3, [pc, #1460]	; 47442c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6dc>
  473e74:	e08f3003 	add	r3, pc, r3
  473e78:	e58d3000 	str	r3, [sp]
  473e7c:	ea000018 	b	473ee4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x194>
  473e80:	ebfc4b6e 	bl	386c40 <__aeabi_uwrite8+0x610>
  473e84:	e3a01001 	mov	r1, #1	; 0x1
  473e88:	e1a00004 	mov	r0, r4
  473e8c:	e594b008 	ldr	fp, [r4, #8]
  473e90:	ebfc4b78 	bl	386c78 <__aeabi_uwrite8+0x648>
  473e94:	e3500000 	cmp	r0, #0	; 0x0
  473e98:	1a000003 	bne	473eac <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x15c>
  473e9c:	e1a00004 	mov	r0, r4
  473ea0:	eb0b2c5c 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  473ea4:	e1a00004 	mov	r0, r4
  473ea8:	ebfc61ed 	bl	38c664 <_ZdlPv>
  473eac:	e155000b 	cmp	r5, fp
  473eb0:	2a00001a 	bcs	473f20 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x1d0>
  473eb4:	e1d820be 	ldrh	r2, [r8, #14]
  473eb8:	e1d730be 	ldrh	r3, [r7, #14]
  473ebc:	e0229592 	mla	r2, r2, r5, r9
  473ec0:	edd27a02 	flds	s15, [r2, #8]
  473ec4:	eef57ac0 	fcmpezs	s15
  473ec8:	e0030593 	mul	r3, r3, r5
  473ecc:	e2855001 	add	r5, r5, #1	; 0x1
  473ed0:	eef1fa10 	fmstat
  473ed4:	a3a02000 	movge	r2, #0	; 0x0
  473ed8:	b3a02001 	movlt	r2, #1	; 0x1
  473edc:	e7962102 	ldr	r2, [r6, r2, lsl #2]
  473ee0:	e78a2003 	str	r2, [sl, r3]
  473ee4:	e59d3020 	ldr	r3, [sp, #32]
  473ee8:	e3530000 	cmp	r3, #0	; 0x0
  473eec:	0a0000b7 	beq	4741d0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x480>
  473ef0:	e5934008 	ldr	r4, [r3, #8]
  473ef4:	e3a01001 	mov	r1, #1	; 0x1
  473ef8:	e2540000 	subs	r0, r4, #0	; 0x0
  473efc:	1affffdf 	bne	473e80 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x130>
  473f00:	e59d3004 	ldr	r3, [sp, #4]
  473f04:	e3a010a6 	mov	r1, #166	; 0xa6
  473f08:	e59d0000 	ldr	r0, [sp]
  473f0c:	e08f2003 	add	r2, pc, r3
  473f10:	e59f3518 	ldr	r3, [pc, #1304]	; 474430 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6e0>
  473f14:	e08f3003 	add	r3, pc, r3
  473f18:	ebfbf518 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473f1c:	eaffffd8 	b	473e84 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x134>
  473f20:	e35a0000 	cmp	sl, #0	; 0x0
  473f24:	0a00000c 	beq	473f5c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x20c>
  473f28:	e5970000 	ldr	r0, [r7]
  473f2c:	e3500000 	cmp	r0, #0	; 0x0
  473f30:	1a000008 	bne	473f58 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x208>
  473f34:	e59f04f8 	ldr	r0, [pc, #1272]	; 474434 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6e4>
  473f38:	e3a010a6 	mov	r1, #166	; 0xa6
  473f3c:	e59f24f4 	ldr	r2, [pc, #1268]	; 474438 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6e8>
  473f40:	e59f34f4 	ldr	r3, [pc, #1268]	; 47443c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6ec>
  473f44:	e08f0000 	add	r0, pc, r0
  473f48:	e08f2002 	add	r2, pc, r2
  473f4c:	e08f3003 	add	r3, pc, r3
  473f50:	ebfbf50a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473f54:	e5970000 	ldr	r0, [r7]
  473f58:	ebfc55af 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  473f5c:	e28d0024 	add	r0, sp, #36	; 0x24
  473f60:	ebfe02d7 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  473f64:	e59d0020 	ldr	r0, [sp, #32]
  473f68:	e3500000 	cmp	r0, #0	; 0x0
  473f6c:	0a000000 	beq	473f74 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x224>
  473f70:	ebfc5599 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  473f74:	e59d001c 	ldr	r0, [sp, #28]
  473f78:	e3500000 	cmp	r0, #0	; 0x0
  473f7c:	0a000000 	beq	473f84 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x234>
  473f80:	ebfc5595 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  473f84:	e59d2008 	ldr	r2, [sp, #8]
  473f88:	e5923170 	ldr	r3, [r2, #368]
  473f8c:	e3530000 	cmp	r3, #0	; 0x0
  473f90:	0a000085 	beq	4741ac <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x45c>
  473f94:	e1a01003 	mov	r1, r3
  473f98:	e28d0024 	add	r0, sp, #36	; 0x24
  473f9c:	e5933000 	ldr	r3, [r3]
  473fa0:	e1a0e00f 	mov	lr, pc
  473fa4:	e593f0f8 	ldr	pc, [r3, #248]
  473fa8:	e59d3024 	ldr	r3, [sp, #36]
  473fac:	e3530000 	cmp	r3, #0	; 0x0
  473fb0:	0a0000ab 	beq	474264 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x514>
  473fb4:	e1a01003 	mov	r1, r3
  473fb8:	e28d0020 	add	r0, sp, #32	; 0x20
  473fbc:	e5933000 	ldr	r3, [r3]
  473fc0:	e3a02000 	mov	r2, #0	; 0x0
  473fc4:	e1a0e00f 	mov	lr, pc
  473fc8:	e593f014 	ldr	pc, [r3, #20]
  473fcc:	e59d3020 	ldr	r3, [sp, #32]
  473fd0:	e3530000 	cmp	r3, #0	; 0x0
  473fd4:	0a0000ca 	beq	474304 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x5b4>
  473fd8:	e5930008 	ldr	r0, [r3, #8]
  473fdc:	e3500000 	cmp	r0, #0	; 0x0
  473fe0:	e58d001c 	str	r0, [sp, #28]
  473fe4:	0a000094 	beq	47423c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x4ec>
  473fe8:	e3a01001 	mov	r1, #1	; 0x1
  473fec:	ebfc4b13 	bl	386c40 <__aeabi_uwrite8+0x610>
  473ff0:	e59d001c 	ldr	r0, [sp, #28]
  473ff4:	e3500000 	cmp	r0, #0	; 0x0
  473ff8:	0a00008f 	beq	47423c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x4ec>
  473ffc:	e3a01012 	mov	r1, #18	; 0x12
  474000:	e2802014 	add	r2, r0, #20	; 0x14
  474004:	e5903010 	ldr	r3, [r0, #16]
  474008:	eb0b2ce3 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  47400c:	e1a07000 	mov	r7, r0
  474010:	e5900000 	ldr	r0, [r0]
  474014:	e3500000 	cmp	r0, #0	; 0x0
  474018:	0a00007d 	beq	474214 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x4c4>
  47401c:	e3a01005 	mov	r1, #5	; 0x5
  474020:	e3a02000 	mov	r2, #0	; 0x0
  474024:	e3e03000 	mvn	r3, #0	; 0x0
  474028:	eb0b3455 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  47402c:	e59d5020 	ldr	r5, [sp, #32]
  474030:	e597a004 	ldr	sl, [r7, #4]
  474034:	e3550000 	cmp	r5, #0	; 0x0
  474038:	e080a00a 	add	sl, r0, sl
  47403c:	0a000092 	beq	47428c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x53c>
  474040:	e5954008 	ldr	r4, [r5, #8]
  474044:	e3540000 	cmp	r4, #0	; 0x0
  474048:	0a000099 	beq	4742b4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x564>
  47404c:	e5943014 	ldr	r3, [r4, #20]
  474050:	e2848014 	add	r8, r4, #20	; 0x14
  474054:	e3530000 	cmp	r3, #0	; 0x0
  474058:	0a00009f 	beq	4742dc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x58c>
  47405c:	e5939008 	ldr	r9, [r3, #8]
  474060:	e3a05000 	mov	r5, #0	; 0x0
  474064:	e5983004 	ldr	r3, [r8, #4]
  474068:	e0899003 	add	r9, r9, r3
  47406c:	e59f33cc 	ldr	r3, [pc, #972]	; 474440 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6f0>
  474070:	e08f3003 	add	r3, pc, r3
  474074:	e58d3008 	str	r3, [sp, #8]
  474078:	e59f33c4 	ldr	r3, [pc, #964]	; 474444 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6f4>
  47407c:	e08f3003 	add	r3, pc, r3
  474080:	e58d300c 	str	r3, [sp, #12]
  474084:	e59f33bc 	ldr	r3, [pc, #956]	; 474448 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6f8>
  474088:	e08f3003 	add	r3, pc, r3
  47408c:	e58d3010 	str	r3, [sp, #16]
  474090:	e59f33b4 	ldr	r3, [pc, #948]	; 47444c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x6fc>
  474094:	e58d3004 	str	r3, [sp, #4]
  474098:	e59f33b0 	ldr	r3, [pc, #944]	; 474450 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x700>
  47409c:	e08f3003 	add	r3, pc, r3
  4740a0:	e58d3000 	str	r3, [sp]
  4740a4:	ea000018 	b	47410c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x3bc>
  4740a8:	ebfc4ae4 	bl	386c40 <__aeabi_uwrite8+0x610>
  4740ac:	e3a01001 	mov	r1, #1	; 0x1
  4740b0:	e1a00004 	mov	r0, r4
  4740b4:	e594b008 	ldr	fp, [r4, #8]
  4740b8:	ebfc4aee 	bl	386c78 <__aeabi_uwrite8+0x648>
  4740bc:	e3500000 	cmp	r0, #0	; 0x0
  4740c0:	1a000003 	bne	4740d4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x384>
  4740c4:	e1a00004 	mov	r0, r4
  4740c8:	eb0b2bd2 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  4740cc:	e1a00004 	mov	r0, r4
  4740d0:	ebfc6163 	bl	38c664 <_ZdlPv>
  4740d4:	e155000b 	cmp	r5, fp
  4740d8:	2a00001a 	bcs	474148 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x3f8>
  4740dc:	e1d820be 	ldrh	r2, [r8, #14]
  4740e0:	e1d730be 	ldrh	r3, [r7, #14]
  4740e4:	e0229592 	mla	r2, r2, r5, r9
  4740e8:	edd27a02 	flds	s15, [r2, #8]
  4740ec:	eef57ac0 	fcmpezs	s15
  4740f0:	e0030593 	mul	r3, r3, r5
  4740f4:	e2855001 	add	r5, r5, #1	; 0x1
  4740f8:	eef1fa10 	fmstat
  4740fc:	a3a02000 	movge	r2, #0	; 0x0
  474100:	b3a02001 	movlt	r2, #1	; 0x1
  474104:	e7962102 	ldr	r2, [r6, r2, lsl #2]
  474108:	e78a2003 	str	r2, [sl, r3]
  47410c:	e59d3020 	ldr	r3, [sp, #32]
  474110:	e3530000 	cmp	r3, #0	; 0x0
  474114:	0a000026 	beq	4741b4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x464>
  474118:	e5934008 	ldr	r4, [r3, #8]
  47411c:	e3a01001 	mov	r1, #1	; 0x1
  474120:	e2540000 	subs	r0, r4, #0	; 0x0
  474124:	1affffdf 	bne	4740a8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x358>
  474128:	e59d3004 	ldr	r3, [sp, #4]
  47412c:	e3a010a6 	mov	r1, #166	; 0xa6
  474130:	e59d0000 	ldr	r0, [sp]
  474134:	e08f2003 	add	r2, pc, r3
  474138:	e59f3314 	ldr	r3, [pc, #788]	; 474454 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x704>
  47413c:	e08f3003 	add	r3, pc, r3
  474140:	ebfbf48e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474144:	eaffffd8 	b	4740ac <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x35c>
  474148:	e35a0000 	cmp	sl, #0	; 0x0
  47414c:	0a00000c 	beq	474184 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x434>
  474150:	e5970000 	ldr	r0, [r7]
  474154:	e3500000 	cmp	r0, #0	; 0x0
  474158:	1a000008 	bne	474180 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x430>
  47415c:	e59f02f4 	ldr	r0, [pc, #756]	; 474458 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x708>
  474160:	e3a010a6 	mov	r1, #166	; 0xa6
  474164:	e59f22f0 	ldr	r2, [pc, #752]	; 47445c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x70c>
  474168:	e59f32f0 	ldr	r3, [pc, #752]	; 474460 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x710>
  47416c:	e08f0000 	add	r0, pc, r0
  474170:	e08f2002 	add	r2, pc, r2
  474174:	e08f3003 	add	r3, pc, r3
  474178:	ebfbf480 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47417c:	e5970000 	ldr	r0, [r7]
  474180:	ebfc5525 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  474184:	e28d001c 	add	r0, sp, #28	; 0x1c
  474188:	ebfe024d 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  47418c:	e59d0020 	ldr	r0, [sp, #32]
  474190:	e3500000 	cmp	r0, #0	; 0x0
  474194:	0a000000 	beq	47419c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x44c>
  474198:	ebfc550f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  47419c:	e59d0024 	ldr	r0, [sp, #36]
  4741a0:	e3500000 	cmp	r0, #0	; 0x0
  4741a4:	0a000000 	beq	4741ac <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x45c>
  4741a8:	ebfc550b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4741ac:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4741b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4741b4:	e59d3010 	ldr	r3, [sp, #16]
  4741b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4741bc:	e59d0008 	ldr	r0, [sp, #8]
  4741c0:	e59d200c 	ldr	r2, [sp, #12]
  4741c4:	ebfbf46d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4741c8:	e59d3020 	ldr	r3, [sp, #32]
  4741cc:	eaffffd1 	b	474118 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x3c8>
  4741d0:	e59d3014 	ldr	r3, [sp, #20]
  4741d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4741d8:	e59d000c 	ldr	r0, [sp, #12]
  4741dc:	e59d2010 	ldr	r2, [sp, #16]
  4741e0:	ebfbf466 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4741e4:	e59d3020 	ldr	r3, [sp, #32]
  4741e8:	eaffff40 	b	473ef0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x1a0>
  4741ec:	e59f0270 	ldr	r0, [pc, #624]	; 474464 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x714>
  4741f0:	e3a010a6 	mov	r1, #166	; 0xa6
  4741f4:	e59f226c 	ldr	r2, [pc, #620]	; 474468 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x718>
  4741f8:	e59f326c 	ldr	r3, [pc, #620]	; 47446c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x71c>
  4741fc:	e08f0000 	add	r0, pc, r0
  474200:	e08f2002 	add	r2, pc, r2
  474204:	e08f3003 	add	r3, pc, r3
  474208:	ebfbf45c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47420c:	e59d0024 	ldr	r0, [sp, #36]
  474210:	eafffeef 	b	473dd4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x84>
  474214:	e59f0254 	ldr	r0, [pc, #596]	; 474470 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x720>
  474218:	e3a010a6 	mov	r1, #166	; 0xa6
  47421c:	e59f2250 	ldr	r2, [pc, #592]	; 474474 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x724>
  474220:	e59f3250 	ldr	r3, [pc, #592]	; 474478 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x728>
  474224:	e08f0000 	add	r0, pc, r0
  474228:	e08f2002 	add	r2, pc, r2
  47422c:	e08f3003 	add	r3, pc, r3
  474230:	ebfbf452 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474234:	e5970000 	ldr	r0, [r7]
  474238:	eaffff77 	b	47401c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x2cc>
  47423c:	e59f0238 	ldr	r0, [pc, #568]	; 47447c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x72c>
  474240:	e3a010a6 	mov	r1, #166	; 0xa6
  474244:	e59f2234 	ldr	r2, [pc, #564]	; 474480 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x730>
  474248:	e59f3234 	ldr	r3, [pc, #564]	; 474484 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x734>
  47424c:	e08f0000 	add	r0, pc, r0
  474250:	e08f2002 	add	r2, pc, r2
  474254:	e08f3003 	add	r3, pc, r3
  474258:	ebfbf448 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47425c:	e59d001c 	ldr	r0, [sp, #28]
  474260:	eaffff65 	b	473ffc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x2ac>
  474264:	e59f021c 	ldr	r0, [pc, #540]	; 474488 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x738>
  474268:	e3a010a6 	mov	r1, #166	; 0xa6
  47426c:	e59f2218 	ldr	r2, [pc, #536]	; 47448c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x73c>
  474270:	e59f3218 	ldr	r3, [pc, #536]	; 474490 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x740>
  474274:	e08f0000 	add	r0, pc, r0
  474278:	e08f2002 	add	r2, pc, r2
  47427c:	e08f3003 	add	r3, pc, r3
  474280:	ebfbf43e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474284:	e59d3024 	ldr	r3, [sp, #36]
  474288:	eaffff49 	b	473fb4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x264>
  47428c:	e59f0200 	ldr	r0, [pc, #512]	; 474494 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x744>
  474290:	e3a010a6 	mov	r1, #166	; 0xa6
  474294:	e59f21fc 	ldr	r2, [pc, #508]	; 474498 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x748>
  474298:	e59f31fc 	ldr	r3, [pc, #508]	; 47449c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x74c>
  47429c:	e08f0000 	add	r0, pc, r0
  4742a0:	e08f2002 	add	r2, pc, r2
  4742a4:	e08f3003 	add	r3, pc, r3
  4742a8:	ebfbf434 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4742ac:	e59d5020 	ldr	r5, [sp, #32]
  4742b0:	eaffff62 	b	474040 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x2f0>
  4742b4:	e59f01e4 	ldr	r0, [pc, #484]	; 4744a0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x750>
  4742b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4742bc:	e59f21e0 	ldr	r2, [pc, #480]	; 4744a4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x754>
  4742c0:	e59f31e0 	ldr	r3, [pc, #480]	; 4744a8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x758>
  4742c4:	e08f0000 	add	r0, pc, r0
  4742c8:	e08f2002 	add	r2, pc, r2
  4742cc:	e08f3003 	add	r3, pc, r3
  4742d0:	ebfbf42a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4742d4:	e5954008 	ldr	r4, [r5, #8]
  4742d8:	eaffff5b 	b	47404c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x2fc>
  4742dc:	e59f01c8 	ldr	r0, [pc, #456]	; 4744ac <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x75c>
  4742e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4742e4:	e59f21c4 	ldr	r2, [pc, #452]	; 4744b0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x760>
  4742e8:	e59f31c4 	ldr	r3, [pc, #452]	; 4744b4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x764>
  4742ec:	e08f0000 	add	r0, pc, r0
  4742f0:	e08f2002 	add	r2, pc, r2
  4742f4:	e08f3003 	add	r3, pc, r3
  4742f8:	ebfbf420 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4742fc:	e5943014 	ldr	r3, [r4, #20]
  474300:	eaffff55 	b	47405c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x30c>
  474304:	e59f01ac 	ldr	r0, [pc, #428]	; 4744b8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x768>
  474308:	e3a010a6 	mov	r1, #166	; 0xa6
  47430c:	e59f21a8 	ldr	r2, [pc, #424]	; 4744bc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x76c>
  474310:	e59f31a8 	ldr	r3, [pc, #424]	; 4744c0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x770>
  474314:	e08f0000 	add	r0, pc, r0
  474318:	e08f2002 	add	r2, pc, r2
  47431c:	e08f3003 	add	r3, pc, r3
  474320:	ebfbf416 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474324:	e59d3020 	ldr	r3, [sp, #32]
  474328:	eaffff2a 	b	473fd8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x288>
  47432c:	e59f0190 	ldr	r0, [pc, #400]	; 4744c4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x774>
  474330:	e3a010a6 	mov	r1, #166	; 0xa6
  474334:	e59f218c 	ldr	r2, [pc, #396]	; 4744c8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x778>
  474338:	e59f318c 	ldr	r3, [pc, #396]	; 4744cc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x77c>
  47433c:	e08f0000 	add	r0, pc, r0
  474340:	e08f2002 	add	r2, pc, r2
  474344:	e08f3003 	add	r3, pc, r3
  474348:	ebfbf40c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47434c:	e5954008 	ldr	r4, [r5, #8]
  474350:	eafffeb3 	b	473e24 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0xd4>
  474354:	e59f0174 	ldr	r0, [pc, #372]	; 4744d0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x780>
  474358:	e3a010a6 	mov	r1, #166	; 0xa6
  47435c:	e59f2170 	ldr	r2, [pc, #368]	; 4744d4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x784>
  474360:	e59f3170 	ldr	r3, [pc, #368]	; 4744d8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x788>
  474364:	e08f0000 	add	r0, pc, r0
  474368:	e08f2002 	add	r2, pc, r2
  47436c:	e08f3003 	add	r3, pc, r3
  474370:	ebfbf402 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474374:	e59d5020 	ldr	r5, [sp, #32]
  474378:	eafffea6 	b	473e18 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0xc8>
  47437c:	e59f0158 	ldr	r0, [pc, #344]	; 4744dc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x78c>
  474380:	e3a010a6 	mov	r1, #166	; 0xa6
  474384:	e59f2154 	ldr	r2, [pc, #340]	; 4744e0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x790>
  474388:	e59f3154 	ldr	r3, [pc, #340]	; 4744e4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x794>
  47438c:	e08f0000 	add	r0, pc, r0
  474390:	e08f2002 	add	r2, pc, r2
  474394:	e08f3003 	add	r3, pc, r3
  474398:	ebfbf3f8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47439c:	e5943014 	ldr	r3, [r4, #20]
  4743a0:	eafffea3 	b	473e34 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0xe4>
  4743a4:	e59f013c 	ldr	r0, [pc, #316]	; 4744e8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x798>
  4743a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4743ac:	e59f2138 	ldr	r2, [pc, #312]	; 4744ec <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x79c>
  4743b0:	e59f3138 	ldr	r3, [pc, #312]	; 4744f0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7a0>
  4743b4:	e08f0000 	add	r0, pc, r0
  4743b8:	e08f2002 	add	r2, pc, r2
  4743bc:	e08f3003 	add	r3, pc, r3
  4743c0:	ebfbf3ee 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4743c4:	e59d301c 	ldr	r3, [sp, #28]
  4743c8:	eafffe6f 	b	473d8c <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x3c>
  4743cc:	e59f0120 	ldr	r0, [pc, #288]	; 4744f4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7a4>
  4743d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4743d4:	e59f211c 	ldr	r2, [pc, #284]	; 4744f8 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7a8>
  4743d8:	e59f311c 	ldr	r3, [pc, #284]	; 4744fc <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7ac>
  4743dc:	e08f0000 	add	r0, pc, r0
  4743e0:	e08f2002 	add	r2, pc, r2
  4743e4:	e08f3003 	add	r3, pc, r3
  4743e8:	ebfbf3e4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4743ec:	e5970000 	ldr	r0, [r7]
  4743f0:	eafffe7f 	b	473df4 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0xa4>
  4743f4:	e59f0104 	ldr	r0, [pc, #260]	; 474500 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7b0>
  4743f8:	e3a010a6 	mov	r1, #166	; 0xa6
  4743fc:	e59f2100 	ldr	r2, [pc, #256]	; 474504 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7b4>
  474400:	e59f3100 	ldr	r3, [pc, #256]	; 474508 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x7b8>
  474404:	e08f0000 	add	r0, pc, r0
  474408:	e08f2002 	add	r2, pc, r2
  47440c:	e08f3003 	add	r3, pc, r3
  474410:	ebfbf3da 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474414:	e59d3020 	ldr	r3, [sp, #32]
  474418:	eafffe64 	b	473db0 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE+0x60>
  47441c:	008c59f0 	.word	0x008c59f0
  474420:	008b5f48 	.word	0x008b5f48
  474424:	008c5a48 	.word	0x008c5a48
  474428:	008b5f68 	.word	0x008b5f68
  47442c:	008b5f20 	.word	0x008b5f20
  474430:	008b5ebc 	.word	0x008b5ebc
  474434:	008b5e50 	.word	0x008b5e50
  474438:	008c573c 	.word	0x008c573c
  47443c:	008b5e84 	.word	0x008b5e84
  474440:	008b5d24 	.word	0x008b5d24
  474444:	008c5828 	.word	0x008c5828
  474448:	008b5d48 	.word	0x008b5d48
  47444c:	008c57c8 	.word	0x008c57c8
  474450:	008b5cf8 	.word	0x008b5cf8
  474454:	008b5c94 	.word	0x008b5c94
  474458:	008b5c28 	.word	0x008b5c28
  47445c:	008c5514 	.word	0x008c5514
  474460:	008b5c5c 	.word	0x008b5c5c
  474464:	008b5b98 	.word	0x008b5b98
  474468:	008c542c 	.word	0x008c542c
  47446c:	008b5bcc 	.word	0x008b5bcc
  474470:	008b5b70 	.word	0x008b5b70
  474474:	008c545c 	.word	0x008c545c
  474478:	008b5ba4 	.word	0x008b5ba4
  47447c:	008b5b48 	.word	0x008b5b48
  474480:	008c53dc 	.word	0x008c53dc
  474484:	008b5b7c 	.word	0x008b5b7c
  474488:	008b5b20 	.word	0x008b5b20
  47448c:	008c55dc 	.word	0x008c55dc
  474490:	008b5b54 	.word	0x008b5b54
  474494:	008b5af8 	.word	0x008b5af8
  474498:	008c5604 	.word	0x008c5604
  47449c:	008b5b2c 	.word	0x008b5b2c
  4744a0:	008b5ad0 	.word	0x008b5ad0
  4744a4:	008c5364 	.word	0x008c5364
  4744a8:	008b5b04 	.word	0x008b5b04
  4744ac:	008b5aa8 	.word	0x008b5aa8
  4744b0:	008c5394 	.word	0x008c5394
  4744b4:	008b5adc 	.word	0x008b5adc
  4744b8:	008b5a80 	.word	0x008b5a80
  4744bc:	008c558c 	.word	0x008c558c
  4744c0:	008b5ab4 	.word	0x008b5ab4
  4744c4:	008b5a58 	.word	0x008b5a58
  4744c8:	008c52ec 	.word	0x008c52ec
  4744cc:	008b5a8c 	.word	0x008b5a8c
  4744d0:	008b5a30 	.word	0x008b5a30
  4744d4:	008c553c 	.word	0x008c553c
  4744d8:	008b5a64 	.word	0x008b5a64
  4744dc:	008b5a08 	.word	0x008b5a08
  4744e0:	008c52f4 	.word	0x008c52f4
  4744e4:	008b5a3c 	.word	0x008b5a3c
  4744e8:	008b59e0 	.word	0x008b59e0
  4744ec:	008c549c 	.word	0x008c549c
  4744f0:	008b5a14 	.word	0x008b5a14
  4744f4:	008b59b8 	.word	0x008b59b8
  4744f8:	008c52a4 	.word	0x008c52a4
  4744fc:	008b59ec 	.word	0x008b59ec
  474500:	008b5990 	.word	0x008b5990
  474504:	008c549c 	.word	0x008c549c
  474508:	008b59c4 	.word	0x008b59c4
