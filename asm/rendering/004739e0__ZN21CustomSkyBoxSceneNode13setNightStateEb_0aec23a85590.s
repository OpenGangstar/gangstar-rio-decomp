/* _ZN21CustomSkyBoxSceneNode13setNightStateEb
 * CustomSkyBoxSceneNode::setNightState(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19939
 * Address: 0x004739e0  Size: 0x370
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 19939
 * Status: analysis listing
 */

004739e0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb>:
  4739e0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4739e4:	ed2d8b02 	vstmdb	sp!, {d8}
  4739e8:	e590316c 	ldr	r3, [r0, #364]
  4739ec:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4739f0:	e1a06000 	mov	r6, r0
  4739f4:	e3530000 	cmp	r3, #0	; 0x0
  4739f8:	e1a04001 	mov	r4, r1
  4739fc:	0a00008b 	beq	473c30 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x250>
  473a00:	e5d03194 	ldrb	r3, [r0, #404]
  473a04:	e1530001 	cmp	r3, r1
  473a08:	0a000088 	beq	473c30 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x250>
  473a0c:	e5c61194 	strb	r1, [r6, #404]
  473a10:	eeb48a00 	fconsts	s16, #64
  473a14:	ebfc76eb 	bl	3915c8 <_Z14GetVideoDriverv>
  473a18:	e3540000 	cmp	r4, #0	; 0x0
  473a1c:	e3a01001 	mov	r1, #1	; 0x1
  473a20:	e3a02000 	mov	r2, #0	; 0x0
  473a24:	eddf7ab3 	flds	s15, [pc, #716]
  473a28:	0eb08a67 	fcpyseq	s16, s15
  473a2c:	e590c078 	ldr	ip, [r0, #120]
  473a30:	e1a0a000 	mov	sl, r0
  473a34:	e5903000 	ldr	r3, [r0]
  473a38:	e00cc001 	and	ip, ip, r1
  473a3c:	e58dc014 	str	ip, [sp, #20]
  473a40:	e1a0e00f 	mov	lr, pc
  473a44:	e593f084 	ldr	pc, [r3, #132]
  473a48:	e596316c 	ldr	r3, [r6, #364]
  473a4c:	e28d0024 	add	r0, sp, #36	; 0x24
  473a50:	e1a01003 	mov	r1, r3
  473a54:	e5933000 	ldr	r3, [r3]
  473a58:	e1a0e00f 	mov	lr, pc
  473a5c:	e593f0f8 	ldr	pc, [r3, #248]
  473a60:	e59d3024 	ldr	r3, [sp, #36]
  473a64:	e3530000 	cmp	r3, #0	; 0x0
  473a68:	0a000098 	beq	473cd0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x2f0>
  473a6c:	e1a01003 	mov	r1, r3
  473a70:	e28d0020 	add	r0, sp, #32	; 0x20
  473a74:	e5933000 	ldr	r3, [r3]
  473a78:	e3a02000 	mov	r2, #0	; 0x0
  473a7c:	e1a0e00f 	mov	lr, pc
  473a80:	e593f014 	ldr	pc, [r3, #20]
  473a84:	e59d3020 	ldr	r3, [sp, #32]
  473a88:	e3530000 	cmp	r3, #0	; 0x0
  473a8c:	0a00007b 	beq	473c80 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x2a0>
  473a90:	e5930008 	ldr	r0, [r3, #8]
  473a94:	e3500000 	cmp	r0, #0	; 0x0
  473a98:	e58d001c 	str	r0, [sp, #28]
  473a9c:	0a00006d 	beq	473c58 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x278>
  473aa0:	e3a01001 	mov	r1, #1	; 0x1
  473aa4:	ebfc4c65 	bl	386c40 <__aeabi_uwrite8+0x610>
  473aa8:	e59d001c 	ldr	r0, [sp, #28]
  473aac:	e3500000 	cmp	r0, #0	; 0x0
  473ab0:	0a000068 	beq	473c58 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x278>
  473ab4:	e3a01001 	mov	r1, #1	; 0x1
  473ab8:	e2802014 	add	r2, r0, #20	; 0x14
  473abc:	e5903010 	ldr	r3, [r0, #16]
  473ac0:	eb0b2e35 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  473ac4:	e1a07000 	mov	r7, r0
  473ac8:	e5900000 	ldr	r0, [r0]
  473acc:	e3500000 	cmp	r0, #0	; 0x0
  473ad0:	0a000074 	beq	473ca8 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x2c8>
  473ad4:	e3e03000 	mvn	r3, #0	; 0x0
  473ad8:	e3a01005 	mov	r1, #5	; 0x5
  473adc:	e3a02000 	mov	r2, #0	; 0x0
  473ae0:	e3a05000 	mov	r5, #0	; 0x0
  473ae4:	eb0b35a6 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  473ae8:	e59f320c 	ldr	r3, [pc, #524]	; 473cfc <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x31c>
  473aec:	e5978004 	ldr	r8, [r7, #4]
  473af0:	e08f3003 	add	r3, pc, r3
  473af4:	e58d3008 	str	r3, [sp, #8]
  473af8:	e59f3200 	ldr	r3, [pc, #512]	; 473d00 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x320>
  473afc:	e59f9200 	ldr	r9, [pc, #512]	; 473d04 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x324>
  473b00:	e08f3003 	add	r3, pc, r3
  473b04:	e58d300c 	str	r3, [sp, #12]
  473b08:	e59f31f8 	ldr	r3, [pc, #504]	; 473d08 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x328>
  473b0c:	e08f3003 	add	r3, pc, r3
  473b10:	e58d3010 	str	r3, [sp, #16]
  473b14:	e59f31f0 	ldr	r3, [pc, #496]	; 473d0c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x32c>
  473b18:	e08f3003 	add	r3, pc, r3
  473b1c:	e58d3004 	str	r3, [sp, #4]
  473b20:	e0808008 	add	r8, r0, r8
  473b24:	ea000014 	b	473b7c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x19c>
  473b28:	ebfc4c44 	bl	386c40 <__aeabi_uwrite8+0x610>
  473b2c:	e3a01001 	mov	r1, #1	; 0x1
  473b30:	e1a00004 	mov	r0, r4
  473b34:	e594b008 	ldr	fp, [r4, #8]
  473b38:	ebfc4c4e 	bl	386c78 <__aeabi_uwrite8+0x648>
  473b3c:	e3500000 	cmp	r0, #0	; 0x0
  473b40:	1a000003 	bne	473b54 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x174>
  473b44:	e1a00004 	mov	r0, r4
  473b48:	eb0b2d32 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  473b4c:	e1a00004 	mov	r0, r4
  473b50:	ebfc62c3 	bl	38c664 <_ZdlPv>
  473b54:	e155000b 	cmp	r5, fp
  473b58:	2a000015 	bcs	473bb4 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x1d4>
  473b5c:	e5962130 	ldr	r2, [r6, #304]
  473b60:	e1d730be 	ldrh	r3, [r7, #14]
  473b64:	e0822185 	add	r2, r2, r5, lsl #3
  473b68:	edd27a01 	flds	s15, [r2, #4]
  473b6c:	ee787a27 	fadds	s15, s16, s15
  473b70:	e0238593 	mla	r3, r3, r5, r8
  473b74:	e2855001 	add	r5, r5, #1	; 0x1
  473b78:	edc37a01 	fsts	s15, [r3, #4]
  473b7c:	e59d3020 	ldr	r3, [sp, #32]
  473b80:	e3530000 	cmp	r3, #0	; 0x0
  473b84:	0a00002c 	beq	473c3c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x25c>
  473b88:	e5934008 	ldr	r4, [r3, #8]
  473b8c:	e3a01001 	mov	r1, #1	; 0x1
  473b90:	e2540000 	subs	r0, r4, #0	; 0x0
  473b94:	1affffe3 	bne	473b28 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x148>
  473b98:	e59f3170 	ldr	r3, [pc, #368]	; 473d10 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x330>
  473b9c:	e08f2009 	add	r2, pc, r9
  473ba0:	e59d0004 	ldr	r0, [sp, #4]
  473ba4:	e3a010a6 	mov	r1, #166	; 0xa6
  473ba8:	e08f3003 	add	r3, pc, r3
  473bac:	ebfbf5f3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473bb0:	eaffffdd 	b	473b2c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x14c>
  473bb4:	e3580000 	cmp	r8, #0	; 0x0
  473bb8:	0a00000c 	beq	473bf0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x210>
  473bbc:	e5970000 	ldr	r0, [r7]
  473bc0:	e3500000 	cmp	r0, #0	; 0x0
  473bc4:	1a000008 	bne	473bec <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x20c>
  473bc8:	e59f0144 	ldr	r0, [pc, #324]	; 473d14 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x334>
  473bcc:	e3a010a6 	mov	r1, #166	; 0xa6
  473bd0:	e59f2140 	ldr	r2, [pc, #320]	; 473d18 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x338>
  473bd4:	e59f3140 	ldr	r3, [pc, #320]	; 473d1c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x33c>
  473bd8:	e08f0000 	add	r0, pc, r0
  473bdc:	e08f2002 	add	r2, pc, r2
  473be0:	e08f3003 	add	r3, pc, r3
  473be4:	ebfbf5e5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473be8:	e5970000 	ldr	r0, [r7]
  473bec:	ebfc568a 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  473bf0:	e28d001c 	add	r0, sp, #28	; 0x1c
  473bf4:	ebfe03b2 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  473bf8:	e59d0020 	ldr	r0, [sp, #32]
  473bfc:	e3500000 	cmp	r0, #0	; 0x0
  473c00:	0a000000 	beq	473c08 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x228>
  473c04:	ebfc5674 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  473c08:	e59d0024 	ldr	r0, [sp, #36]
  473c0c:	e3500000 	cmp	r0, #0	; 0x0
  473c10:	0a000000 	beq	473c18 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x238>
  473c14:	ebfc5670 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  473c18:	e1a0000a 	mov	r0, sl
  473c1c:	e59d2014 	ldr	r2, [sp, #20]
  473c20:	e59a3000 	ldr	r3, [sl]
  473c24:	e3a01001 	mov	r1, #1	; 0x1
  473c28:	e1a0e00f 	mov	lr, pc
  473c2c:	e593f084 	ldr	pc, [r3, #132]
  473c30:	e28dd02c 	add	sp, sp, #44	; 0x2c
  473c34:	ecbd8b02 	vldmia	sp!, {d8}
  473c38:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  473c3c:	e59d3010 	ldr	r3, [sp, #16]
  473c40:	e3a010a6 	mov	r1, #166	; 0xa6
  473c44:	e59d0008 	ldr	r0, [sp, #8]
  473c48:	e59d200c 	ldr	r2, [sp, #12]
  473c4c:	ebfbf5cb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473c50:	e59d3020 	ldr	r3, [sp, #32]
  473c54:	eaffffcb 	b	473b88 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x1a8>
  473c58:	e59f00c0 	ldr	r0, [pc, #192]	; 473d20 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x340>
  473c5c:	e3a010a6 	mov	r1, #166	; 0xa6
  473c60:	e59f20bc 	ldr	r2, [pc, #188]	; 473d24 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x344>
  473c64:	e59f30bc 	ldr	r3, [pc, #188]	; 473d28 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x348>
  473c68:	e08f0000 	add	r0, pc, r0
  473c6c:	e08f2002 	add	r2, pc, r2
  473c70:	e08f3003 	add	r3, pc, r3
  473c74:	ebfbf5c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473c78:	e59d001c 	ldr	r0, [sp, #28]
  473c7c:	eaffff8c 	b	473ab4 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xd4>
  473c80:	e59f00a4 	ldr	r0, [pc, #164]	; 473d2c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x34c>
  473c84:	e3a010a6 	mov	r1, #166	; 0xa6
  473c88:	e59f20a0 	ldr	r2, [pc, #160]	; 473d30 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x350>
  473c8c:	e59f30a0 	ldr	r3, [pc, #160]	; 473d34 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x354>
  473c90:	e08f0000 	add	r0, pc, r0
  473c94:	e08f2002 	add	r2, pc, r2
  473c98:	e08f3003 	add	r3, pc, r3
  473c9c:	ebfbf5b7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473ca0:	e59d3020 	ldr	r3, [sp, #32]
  473ca4:	eaffff79 	b	473a90 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xb0>
  473ca8:	e59f0088 	ldr	r0, [pc, #136]	; 473d38 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x358>
  473cac:	e3a010a6 	mov	r1, #166	; 0xa6
  473cb0:	e59f2084 	ldr	r2, [pc, #132]	; 473d3c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x35c>
  473cb4:	e59f3084 	ldr	r3, [pc, #132]	; 473d40 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x360>
  473cb8:	e08f0000 	add	r0, pc, r0
  473cbc:	e08f2002 	add	r2, pc, r2
  473cc0:	e08f3003 	add	r3, pc, r3
  473cc4:	ebfbf5ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473cc8:	e5970000 	ldr	r0, [r7]
  473ccc:	eaffff80 	b	473ad4 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0xf4>
  473cd0:	e59f006c 	ldr	r0, [pc, #108]	; 473d44 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x364>
  473cd4:	e3a010a6 	mov	r1, #166	; 0xa6
  473cd8:	e59f2068 	ldr	r2, [pc, #104]	; 473d48 <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x368>
  473cdc:	e59f3068 	ldr	r3, [pc, #104]	; 473d4c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x36c>
  473ce0:	e08f0000 	add	r0, pc, r0
  473ce4:	e08f2002 	add	r2, pc, r2
  473ce8:	e08f3003 	add	r3, pc, r3
  473cec:	ebfbf5a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473cf0:	e59d3024 	ldr	r3, [sp, #36]
  473cf4:	eaffff5c 	b	473a6c <_ZN21CustomSkyBoxSceneNode13setNightStateEb+0x8c>
  473cf8:	00000000 	.word	0x00000000
  473cfc:	008b62a4 	.word	0x008b62a4
  473d00:	008c5da4 	.word	0x008c5da4
  473d04:	008c5d60 	.word	0x008c5d60
  473d08:	008b62c4 	.word	0x008b62c4
  473d0c:	008b627c 	.word	0x008b627c
  473d10:	008b6228 	.word	0x008b6228
  473d14:	008b61bc 	.word	0x008b61bc
  473d18:	008c5aa8 	.word	0x008c5aa8
  473d1c:	008b61f0 	.word	0x008b61f0
  473d20:	008b612c 	.word	0x008b612c
  473d24:	008c59c0 	.word	0x008c59c0
  473d28:	008b6160 	.word	0x008b6160
  473d2c:	008b6104 	.word	0x008b6104
  473d30:	008c5c10 	.word	0x008c5c10
  473d34:	008b6138 	.word	0x008b6138
  473d38:	008b60dc 	.word	0x008b60dc
  473d3c:	008c59c8 	.word	0x008c59c8
  473d40:	008b6110 	.word	0x008b6110
  473d44:	008b60b4 	.word	0x008b60b4
  473d48:	008c5b70 	.word	0x008c5b70
  473d4c:	008b60e8 	.word	0x008b60e8
