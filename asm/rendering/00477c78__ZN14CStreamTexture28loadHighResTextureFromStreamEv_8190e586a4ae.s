/* _ZN14CStreamTexture28loadHighResTextureFromStreamEv
 * CStreamTexture::loadHighResTextureFromStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10151
 * Address: 0x00477c78  Size: 0x4e4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 10151
 * Status: analysis listing
 */

00477c78 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv>:
  477c78:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  477c7c:	e5d030cc 	ldrb	r3, [r0, #204]
  477c80:	e24dd050 	sub	sp, sp, #80	; 0x50
  477c84:	e1a04000 	mov	r4, r0
  477c88:	e3530000 	cmp	r3, #0	; 0x0
  477c8c:	e2805078 	add	r5, r0, #120	; 0x78
  477c90:	0a00002d 	beq	477d4c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0xd4>
  477c94:	eb000326 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  477c98:	e59470a4 	ldr	r7, [r4, #164]
  477c9c:	e5d06001 	ldrb	r6, [r0, #1]
  477ca0:	e5c46094 	strb	r6, [r4, #148]
  477ca4:	e7973106 	ldr	r3, [r7, r6, lsl #2]
  477ca8:	e3530000 	cmp	r3, #0	; 0x0
  477cac:	0a0000a1 	beq	477f38 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x2c0>
  477cb0:	e28d6030 	add	r6, sp, #48	; 0x30
  477cb4:	e5931008 	ldr	r1, [r3, #8]
  477cb8:	e28d204c 	add	r2, sp, #76	; 0x4c
  477cbc:	e1a00006 	mov	r0, r6
  477cc0:	ebfdf4e0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  477cc4:	e1a01006 	mov	r1, r6
  477cc8:	e1a00005 	mov	r0, r5
  477ccc:	eb0052e2 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  477cd0:	e59d0030 	ldr	r0, [sp, #48]
  477cd4:	e28d1044 	add	r1, sp, #68	; 0x44
  477cd8:	e240000c 	sub	r0, r0, #12	; 0xc
  477cdc:	ebfe34df 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  477ce0:	e5942078 	ldr	r2, [r4, #120]
  477ce4:	e3a01000 	mov	r1, #0	; 0x0
  477ce8:	e1a00005 	mov	r0, r5
  477cec:	e1a03001 	mov	r3, r1
  477cf0:	e512200c 	ldr	r2, [r2, #-12]
  477cf4:	e352000a 	cmp	r2, #10	; 0xa
  477cf8:	23a0200a 	movcs	r2, #10	; 0xa
  477cfc:	ebff709f 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  477d00:	e594009c 	ldr	r0, [r4, #156]
  477d04:	e3500000 	cmp	r0, #0	; 0x0
  477d08:	0a00000f 	beq	477d4c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0xd4>
  477d0c:	e2800008 	add	r0, r0, #8	; 0x8
  477d10:	e5941078 	ldr	r1, [r4, #120]
  477d14:	eb009fda 	bl	49fc84 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x21e4>
  477d18:	e3700001 	cmn	r0, #1	; 0x1
  477d1c:	0a00000a 	beq	477d4c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0xd4>
  477d20:	e594109c 	ldr	r1, [r4, #156]
  477d24:	e28400a0 	add	r0, r4, #160	; 0xa0
  477d28:	eb0052b4 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  477d2c:	e3a03001 	mov	r3, #1	; 0x1
  477d30:	e1a00004 	mov	r0, r4
  477d34:	e5843084 	str	r3, [r4, #132]
  477d38:	e284109c 	add	r1, r4, #156	; 0x9c
  477d3c:	e3a03000 	mov	r3, #0	; 0x0
  477d40:	e5c43095 	strb	r3, [r4, #149]
  477d44:	ebfffe11 	bl	477590 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  477d48:	ea000065 	b	477ee4 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x26c>
  477d4c:	e1a00004 	mov	r0, r4
  477d50:	e5941078 	ldr	r1, [r4, #120]
  477d54:	ebfc5369 	bl	38cb00 <_ZN20MemoryMappedFileRead10openAndMapEPKc>
  477d58:	e3500000 	cmp	r0, #0	; 0x0
  477d5c:	0a000043 	beq	477e70 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x1f8>
  477d60:	e5946078 	ldr	r6, [r4, #120]
  477d64:	e59f13a8 	ldr	r1, [pc, #936]	; 478114 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x49c>
  477d68:	e1a00006 	mov	r0, r6
  477d6c:	e08f1001 	add	r1, pc, r1
  477d70:	ebfbe561 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  477d74:	e3500000 	cmp	r0, #0	; 0x0
  477d78:	0a00005b 	beq	477eec <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x274>
  477d7c:	e3a07000 	mov	r7, #0	; 0x0
  477d80:	e59f1390 	ldr	r1, [pc, #912]	; 478118 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4a0>
  477d84:	e28d8028 	add	r8, sp, #40	; 0x28
  477d88:	e28d2048 	add	r2, sp, #72	; 0x48
  477d8c:	e1a00008 	mov	r0, r8
  477d90:	e08f1001 	add	r1, pc, r1
  477d94:	e28d602c 	add	r6, sp, #44	; 0x2c
  477d98:	ebfdf4aa 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  477d9c:	e1a03008 	mov	r3, r8
  477da0:	e1a00006 	mov	r0, r6
  477da4:	e1a01004 	mov	r1, r4
  477da8:	e1a02004 	mov	r2, r4
  477dac:	e88d00a0 	stm	sp, {r5, r7}
  477db0:	e3a07000 	mov	r7, #0	; 0x0
  477db4:	e58d7008 	str	r7, [sp, #8]
  477db8:	eb0000e7 	bl	47815c <_ZN14CStreamTexture20getTextureFromStreamER20MemoryMappedFileReadRKSbIcSt11char_traitsIcE13GameAllocatorIcEES8_ib>
  477dbc:	e59d0028 	ldr	r0, [sp, #40]
  477dc0:	e28d1040 	add	r1, sp, #64	; 0x40
  477dc4:	e240000c 	sub	r0, r0, #12	; 0xc
  477dc8:	ebfe34a4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  477dcc:	e594309c 	ldr	r3, [r4, #156]
  477dd0:	e1530007 	cmp	r3, r7
  477dd4:	0284709c 	addeq	r7, r4, #156	; 0x9c
  477dd8:	0a00000d 	beq	477e14 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x19c>
  477ddc:	eb0002d4 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  477de0:	e5941090 	ldr	r1, [r4, #144]
  477de4:	e1c08dd8 	ldrd	r8, [r0, #216]
  477de8:	e0582001 	subs	r2, r8, r1
  477dec:	e2c93000 	sbc	r3, r9, #0	; 0x0
  477df0:	e1c02df8 	strd	r2, [r0, #216]
  477df4:	e5d430cc 	ldrb	r3, [r4, #204]
  477df8:	e594a09c 	ldr	sl, [r4, #156]
  477dfc:	e3530000 	cmp	r3, #0	; 0x0
  477e00:	1a000056 	bne	477f60 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x2e8>
  477e04:	e284709c 	add	r7, r4, #156	; 0x9c
  477e08:	e3a01000 	mov	r1, #0	; 0x0
  477e0c:	e1a00007 	mov	r0, r7
  477e10:	eb00527a 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  477e14:	e1a00007 	mov	r0, r7
  477e18:	e1a01006 	mov	r1, r6
  477e1c:	eb005166 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  477e20:	e594309c 	ldr	r3, [r4, #156]
  477e24:	e3530000 	cmp	r3, #0	; 0x0
  477e28:	0a000004 	beq	477e40 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x1c8>
  477e2c:	e59f32e8 	ldr	r3, [pc, #744]	; 47811c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4a4>
  477e30:	e79f3003 	ldr	r3, [pc, r3]
  477e34:	e5933000 	ldr	r3, [r3]
  477e38:	e3530003 	cmp	r3, #3	; 0x3
  477e3c:	0a00005a 	beq	477fac <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x334>
  477e40:	e59d002c 	ldr	r0, [sp, #44]
  477e44:	ebfff59b 	bl	4754b8 <_Z12CheckTexVramPN6glitch5video8ITextureE>
  477e48:	e5840090 	str	r0, [r4, #144]
  477e4c:	eb0002b8 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  477e50:	e5942090 	ldr	r2, [r4, #144]
  477e54:	e1a03000 	mov	r3, r0
  477e58:	e1a00006 	mov	r0, r6
  477e5c:	e1c38dd8 	ldrd	r8, [r3, #216]
  477e60:	e0986002 	adds	r6, r8, r2
  477e64:	e2a97000 	adc	r7, r9, #0	; 0x0
  477e68:	e1c36df8 	strd	r6, [r3, #216]
  477e6c:	ebfdf2ce 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477e70:	e5d430cc 	ldrb	r3, [r4, #204]
  477e74:	e3530000 	cmp	r3, #0	; 0x0
  477e78:	0a000017 	beq	477edc <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x264>
  477e7c:	e59430a0 	ldr	r3, [r4, #160]
  477e80:	e3530000 	cmp	r3, #0	; 0x0
  477e84:	0a00007d 	beq	478080 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x408>
  477e88:	e594609c 	ldr	r6, [r4, #156]
  477e8c:	e3560000 	cmp	r6, #0	; 0x0
  477e90:	0a000084 	beq	4780a8 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x430>
  477e94:	e59400a0 	ldr	r0, [r4, #160]
  477e98:	e3500000 	cmp	r0, #0	; 0x0
  477e9c:	e58d0014 	str	r0, [sp, #20]
  477ea0:	0a000001 	beq	477eac <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x234>
  477ea4:	e2800004 	add	r0, r0, #4	; 0x4
  477ea8:	ebfc45c2 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  477eac:	e28d5014 	add	r5, sp, #20	; 0x14
  477eb0:	e3a02000 	mov	r2, #0	; 0x0
  477eb4:	e1a01005 	mov	r1, r5
  477eb8:	e1a00006 	mov	r0, r6
  477ebc:	eb0b99d9 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  477ec0:	e1a00005 	mov	r0, r5
  477ec4:	ebfdf2b8 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477ec8:	e3a03000 	mov	r3, #0	; 0x0
  477ecc:	e1a00004 	mov	r0, r4
  477ed0:	e5c43095 	strb	r3, [r4, #149]
  477ed4:	e284109c 	add	r1, r4, #156	; 0x9c
  477ed8:	ebfffdac 	bl	477590 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  477edc:	e3a03001 	mov	r3, #1	; 0x1
  477ee0:	e5843084 	str	r3, [r4, #132]
  477ee4:	e28dd050 	add	sp, sp, #80	; 0x50
  477ee8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  477eec:	e59f122c 	ldr	r1, [pc, #556]	; 478120 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4a8>
  477ef0:	e1a00006 	mov	r0, r6
  477ef4:	e08f1001 	add	r1, pc, r1
  477ef8:	ebfbe4ff 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  477efc:	e2508000 	subs	r8, r0, #0	; 0x0
  477f00:	1affff9d 	bne	477d7c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x104>
  477f04:	e59f3218 	ldr	r3, [pc, #536]	; 478124 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4ac>
  477f08:	e1a00006 	mov	r0, r6
  477f0c:	e59f1214 	ldr	r1, [pc, #532]	; 478128 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4b0>
  477f10:	e79f3003 	ldr	r3, [pc, r3]
  477f14:	e08f1001 	add	r1, pc, r1
  477f18:	e5936000 	ldr	r6, [r3]
  477f1c:	ebfbe4f6 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  477f20:	e596706c 	ldr	r7, [r6, #108]
  477f24:	e3500000 	cmp	r0, #0	; 0x0
  477f28:	0a000068 	beq	4780d0 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x458>
  477f2c:	e5967068 	ldr	r7, [r6, #104]
  477f30:	e5c4808c 	strb	r8, [r4, #140]
  477f34:	eaffff91 	b	477d80 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x108>
  477f38:	e59f01ec 	ldr	r0, [pc, #492]	; 47812c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4b4>
  477f3c:	e3a010a6 	mov	r1, #166	; 0xa6
  477f40:	e59f21e8 	ldr	r2, [pc, #488]	; 478130 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4b8>
  477f44:	e59f31e8 	ldr	r3, [pc, #488]	; 478134 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4bc>
  477f48:	e08f0000 	add	r0, pc, r0
  477f4c:	e08f2002 	add	r2, pc, r2
  477f50:	e08f3003 	add	r3, pc, r3
  477f54:	ebfbe509 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  477f58:	e7973106 	ldr	r3, [r7, r6, lsl #2]
  477f5c:	eaffff53 	b	477cb0 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x38>
  477f60:	eb000273 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  477f64:	edd07a01 	flds	s15, [r0, #4]
  477f68:	eef57ac0 	fcmpezs	s15
  477f6c:	eef1fa10 	fmstat
  477f70:	daffffa3 	ble	477e04 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x18c>
  477f74:	e28d8024 	add	r8, sp, #36	; 0x24
  477f78:	e1a0100a 	mov	r1, sl
  477f7c:	e28400a0 	add	r0, r4, #160	; 0xa0
  477f80:	eb00521e 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  477f84:	e1a01007 	mov	r1, r7
  477f88:	e1a00008 	mov	r0, r8
  477f8c:	eb009b33 	bl	49ec60 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11c0>
  477f90:	e1a0000a 	mov	r0, sl
  477f94:	e1a01008 	mov	r1, r8
  477f98:	e1a02007 	mov	r2, r7
  477f9c:	eb0b99a1 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  477fa0:	e1a00008 	mov	r0, r8
  477fa4:	ebfdf280 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477fa8:	eaffff95 	b	477e04 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x18c>
  477fac:	e59f1184 	ldr	r1, [pc, #388]	; 478138 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4c0>
  477fb0:	e5940078 	ldr	r0, [r4, #120]
  477fb4:	e08f1001 	add	r1, pc, r1
  477fb8:	ebfbe4cf 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  477fbc:	e3500000 	cmp	r0, #0	; 0x0
  477fc0:	0affff9e 	beq	477e40 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x1c8>
  477fc4:	e59f1170 	ldr	r1, [pc, #368]	; 47813c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4c4>
  477fc8:	e1a00005 	mov	r0, r5
  477fcc:	e28d501c 	add	r5, sp, #28	; 0x1c
  477fd0:	e08f1001 	add	r1, pc, r1
  477fd4:	eb00a554 	bl	4a152c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3a8c>
  477fd8:	e28d1034 	add	r1, sp, #52	; 0x34
  477fdc:	e28d2038 	add	r2, sp, #56	; 0x38
  477fe0:	e1a07000 	mov	r7, r0
  477fe4:	e5940078 	ldr	r0, [r4, #120]
  477fe8:	e240000c 	sub	r0, r0, #12	; 0xc
  477fec:	ebfe342b 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  477ff0:	e28dc050 	add	ip, sp, #80	; 0x50
  477ff4:	e59f3144 	ldr	r3, [pc, #324]	; 478140 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4c8>
  477ff8:	e1a01007 	mov	r1, r7
  477ffc:	e3a02004 	mov	r2, #4	; 0x4
  478000:	e08f3003 	add	r3, pc, r3
  478004:	e52c0030 	str	r0, [ip, #-48]!
  478008:	e1a0000c 	mov	r0, ip
  47800c:	eb0061cb 	bl	490740 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7replaceEjjPKc>
  478010:	ebfc656c 	bl	3915c8 <_Z14GetVideoDriverv>
  478014:	e59d2020 	ldr	r2, [sp, #32]
  478018:	e3a03000 	mov	r3, #0	; 0x0
  47801c:	e59010c8 	ldr	r1, [r0, #200]
  478020:	e1a00005 	mov	r0, r5
  478024:	eb0b80a6 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  478028:	e59d101c 	ldr	r1, [sp, #28]
  47802c:	e3510000 	cmp	r1, #0	; 0x0
  478030:	0a00000b 	beq	478064 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x3ec>
  478034:	e594809c 	ldr	r8, [r4, #156]
  478038:	e3580000 	cmp	r8, #0	; 0x0
  47803c:	0a000029 	beq	4780e8 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x470>
  478040:	e28d7018 	add	r7, sp, #24	; 0x18
  478044:	e1a00007 	mov	r0, r7
  478048:	eb009b04 	bl	49ec60 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11c0>
  47804c:	e1a00008 	mov	r0, r8
  478050:	e1a01007 	mov	r1, r7
  478054:	e3a02000 	mov	r2, #0	; 0x0
  478058:	eb0b9972 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  47805c:	e1a00007 	mov	r0, r7
  478060:	ebfdf251 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  478064:	e1a00005 	mov	r0, r5
  478068:	ebfdf24f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  47806c:	e59d0020 	ldr	r0, [sp, #32]
  478070:	e28d103c 	add	r1, sp, #60	; 0x3c
  478074:	e240000c 	sub	r0, r0, #12	; 0xc
  478078:	ebfe33f8 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47807c:	eaffff6f 	b	477e40 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x1c8>
  478080:	e5d42094 	ldrb	r2, [r4, #148]
  478084:	e28400a0 	add	r0, r4, #160	; 0xa0
  478088:	e59430a4 	ldr	r3, [r4, #164]
  47808c:	e3520000 	cmp	r2, #0	; 0x0
  478090:	12422001 	subne	r2, r2, #1	; 0x1
  478094:	03a0200c 	moveq	r2, #12	; 0xc
  478098:	11a02102 	lslne	r2, r2, #2
  47809c:	e7931002 	ldr	r1, [r3, r2]
  4780a0:	eb0051d6 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  4780a4:	eaffff77 	b	477e88 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x210>
  4780a8:	e59f0094 	ldr	r0, [pc, #148]	; 478144 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4cc>
  4780ac:	e3a010a6 	mov	r1, #166	; 0xa6
  4780b0:	e59f2090 	ldr	r2, [pc, #144]	; 478148 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4d0>
  4780b4:	e59f3090 	ldr	r3, [pc, #144]	; 47814c <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4d4>
  4780b8:	e08f0000 	add	r0, pc, r0
  4780bc:	e08f2002 	add	r2, pc, r2
  4780c0:	e08f3003 	add	r3, pc, r3
  4780c4:	ebfbe4ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4780c8:	e594609c 	ldr	r6, [r4, #156]
  4780cc:	eaffff70 	b	477e94 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x21c>
  4780d0:	eb000217 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  4780d4:	eb000ace 	bl	47ac14 <_ZN21CStreamTextureManager23GetAdditionalMipMapSkipEv>
  4780d8:	e6ef0070 	uxtb	r0, r0
  4780dc:	e5c4008c 	strb	r0, [r4, #140]
  4780e0:	e0807007 	add	r7, r0, r7
  4780e4:	eaffff25 	b	477d80 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x108>
  4780e8:	e59f0060 	ldr	r0, [pc, #96]	; 478150 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4d8>
  4780ec:	e3a010a6 	mov	r1, #166	; 0xa6
  4780f0:	e59f205c 	ldr	r2, [pc, #92]	; 478154 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4dc>
  4780f4:	e59f305c 	ldr	r3, [pc, #92]	; 478158 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x4e0>
  4780f8:	e08f0000 	add	r0, pc, r0
  4780fc:	e08f2002 	add	r2, pc, r2
  478100:	e08f3003 	add	r3, pc, r3
  478104:	ebfbe49d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  478108:	e59d101c 	ldr	r1, [sp, #28]
  47810c:	e594809c 	ldr	r8, [r4, #156]
  478110:	eaffffca 	b	478040 <_ZN14CStreamTexture28loadHighResTextureFromStreamEv+0x3c8>
  478114:	008c0980 	.word	0x008c0980
  478118:	008c08f4 	.word	0x008c08f4
  47811c:	00a0dca0 	.word	0x00a0dca0
  478120:	008c0804 	.word	0x008c0804
  478124:	00a0ef8c 	.word	0x00a0ef8c
  478128:	008cb638 	.word	0x008cb638
  47812c:	008b1e4c 	.word	0x008b1e4c
  478130:	008c18b4 	.word	0x008c18b4
  478134:	008b1e80 	.word	0x008b1e80
  478138:	008c0750 	.word	0x008c0750
  47813c:	008b6bc0 	.word	0x008b6bc0
  478140:	008b6ca8 	.word	0x008b6ca8
  478144:	008b1cdc 	.word	0x008b1cdc
  478148:	008c1744 	.word	0x008c1744
  47814c:	008b1d10 	.word	0x008b1d10
  478150:	008b1c9c 	.word	0x008b1c9c
  478154:	008c1704 	.word	0x008c1704
  478158:	008b1cd0 	.word	0x008b1cd0
