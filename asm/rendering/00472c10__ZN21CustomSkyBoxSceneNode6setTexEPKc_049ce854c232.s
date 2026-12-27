/* _ZN21CustomSkyBoxSceneNode6setTexEPKc
 * CustomSkyBoxSceneNode::setTex(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32263
 * Address: 0x00472c10  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 32263
 * Status: analysis listing
 */

00472c10 <_ZN21CustomSkyBoxSceneNode6setTexEPKc>:
  472c10:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  472c14:	e2805f66 	add	r5, r0, #408	; 0x198
  472c18:	e24dd030 	sub	sp, sp, #48	; 0x30
  472c1c:	e1a04000 	mov	r4, r0
  472c20:	e1a00005 	mov	r0, r5
  472c24:	e1a07001 	mov	r7, r1
  472c28:	ebfe151d 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  472c2c:	e3500000 	cmp	r0, #0	; 0x0
  472c30:	0a00008d 	beq	472e6c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x25c>
  472c34:	e594316c 	ldr	r3, [r4, #364]
  472c38:	e3530000 	cmp	r3, #0	; 0x0
  472c3c:	0a00008a 	beq	472e6c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x25c>
  472c40:	e1a00005 	mov	r0, r5
  472c44:	e1a01007 	mov	r1, r7
  472c48:	ebfe0d0a 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  472c4c:	e59f3438 	ldr	r3, [pc, #1080]	; 47308c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x47c>
  472c50:	e3071abc 	movw	r1, #31420	; 0x7abc
  472c54:	e28d602c 	add	r6, sp, #44	; 0x2c
  472c58:	e79f3003 	ldr	r3, [pc, r3]
  472c5c:	e3401001 	movt	r1, #1	; 0x1
  472c60:	e1a02007 	mov	r2, r7
  472c64:	e1a00006 	mov	r0, r6
  472c68:	e593c000 	ldr	ip, [r3]
  472c6c:	e3a03000 	mov	r3, #0	; 0x0
  472c70:	e79c1001 	ldr	r1, [ip, r1]
  472c74:	e5911008 	ldr	r1, [r1, #8]
  472c78:	e59110c8 	ldr	r1, [r1, #200]
  472c7c:	eb0b9590 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  472c80:	e594316c 	ldr	r3, [r4, #364]
  472c84:	e28d0028 	add	r0, sp, #40	; 0x28
  472c88:	e3a02000 	mov	r2, #0	; 0x0
  472c8c:	e1a01003 	mov	r1, r3
  472c90:	e5933000 	ldr	r3, [r3]
  472c94:	e1a0e00f 	mov	lr, pc
  472c98:	e593f08c 	ldr	pc, [r3, #140]
  472c9c:	e59d5028 	ldr	r5, [sp, #40]
  472ca0:	e3550000 	cmp	r5, #0	; 0x0
  472ca4:	0a000002 	beq	472cb4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0xa4>
  472ca8:	e1a00005 	mov	r0, r5
  472cac:	e3a01001 	mov	r1, #1	; 0x1
  472cb0:	ebfc4fe2 	bl	386c40 <__aeabi_uwrite8+0x610>
  472cb4:	e5940160 	ldr	r0, [r4, #352]
  472cb8:	e5845160 	str	r5, [r4, #352]
  472cbc:	e3500000 	cmp	r0, #0	; 0x0
  472cc0:	0a000000 	beq	472cc8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0xb8>
  472cc4:	ebfeb016 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  472cc8:	e59d0028 	ldr	r0, [sp, #40]
  472ccc:	e3500000 	cmp	r0, #0	; 0x0
  472cd0:	0a000000 	beq	472cd8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0xc8>
  472cd4:	ebfeb012 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  472cd8:	e5945160 	ldr	r5, [r4, #352]
  472cdc:	e3550000 	cmp	r5, #0	; 0x0
  472ce0:	11a07005 	movne	r7, r5
  472ce4:	0a000062 	beq	472e74 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x264>
  472ce8:	e5950004 	ldr	r0, [r5, #4]
  472cec:	e3500000 	cmp	r0, #0	; 0x0
  472cf0:	0a000075 	beq	472ecc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x2bc>
  472cf4:	e3a02000 	mov	r2, #0	; 0x0
  472cf8:	e3a01006 	mov	r1, #6	; 0x6
  472cfc:	e1a03002 	mov	r3, r2
  472d00:	eb0b6d26 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  472d04:	eef77a00 	fconsts	s15, #112
  472d08:	e3a02000 	mov	r2, #0	; 0x0
  472d0c:	e28d3014 	add	r3, sp, #20	; 0x14
  472d10:	edcd7a08 	fsts	s15, [sp, #32]
  472d14:	edcd7a05 	fsts	s15, [sp, #20]
  472d18:	edcd7a06 	fsts	s15, [sp, #24]
  472d1c:	edcd7a07 	fsts	s15, [sp, #28]
  472d20:	e1a01000 	mov	r1, r0
  472d24:	e1a00007 	mov	r0, r7
  472d28:	eb0c3f97 	bl	782b8c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  472d2c:	e5945160 	ldr	r5, [r4, #352]
  472d30:	e3550000 	cmp	r5, #0	; 0x0
  472d34:	11a07005 	movne	r7, r5
  472d38:	0a00006d 	beq	472ef4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x2e4>
  472d3c:	e5950004 	ldr	r0, [r5, #4]
  472d40:	e3500000 	cmp	r0, #0	; 0x0
  472d44:	0a000080 	beq	472f4c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x33c>
  472d48:	e3a02000 	mov	r2, #0	; 0x0
  472d4c:	e3a01005 	mov	r1, #5	; 0x5
  472d50:	e1a03002 	mov	r3, r2
  472d54:	eb0b6d11 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  472d58:	eef77a00 	fconsts	s15, #112
  472d5c:	e3a02000 	mov	r2, #0	; 0x0
  472d60:	e28d3004 	add	r3, sp, #4	; 0x4
  472d64:	edcd7a04 	fsts	s15, [sp, #16]
  472d68:	edcd7a01 	fsts	s15, [sp, #4]
  472d6c:	edcd7a02 	fsts	s15, [sp, #8]
  472d70:	edcd7a03 	fsts	s15, [sp, #12]
  472d74:	e1a01000 	mov	r1, r0
  472d78:	e1a00007 	mov	r0, r7
  472d7c:	eb0c3f82 	bl	782b8c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  472d80:	e5945160 	ldr	r5, [r4, #352]
  472d84:	e3550000 	cmp	r5, #0	; 0x0
  472d88:	0a000079 	beq	472f74 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x364>
  472d8c:	e5950004 	ldr	r0, [r5, #4]
  472d90:	e3500000 	cmp	r0, #0	; 0x0
  472d94:	0a000080 	beq	472f9c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x38c>
  472d98:	e3a02000 	mov	r2, #0	; 0x0
  472d9c:	e3a01002 	mov	r1, #2	; 0x2
  472da0:	e1a03002 	mov	r3, r2
  472da4:	eb0b6cfd 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  472da8:	e5945160 	ldr	r5, [r4, #352]
  472dac:	e3550000 	cmp	r5, #0	; 0x0
  472db0:	e1a07000 	mov	r7, r0
  472db4:	0a000082 	beq	472fc4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x3b4>
  472db8:	e5950004 	ldr	r0, [r5, #4]
  472dbc:	e3500000 	cmp	r0, #0	; 0x0
  472dc0:	0a000089 	beq	472fec <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x3dc>
  472dc4:	e3a02000 	mov	r2, #0	; 0x0
  472dc8:	e3a0100c 	mov	r1, #12	; 0xc
  472dcc:	e1a03002 	mov	r3, r2
  472dd0:	eb0b6cf2 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  472dd4:	e1a05000 	mov	r5, r0
  472dd8:	e5940160 	ldr	r0, [r4, #352]
  472ddc:	e3500000 	cmp	r0, #0	; 0x0
  472de0:	0a00008b 	beq	473014 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x404>
  472de4:	e1a03006 	mov	r3, r6
  472de8:	e1a01007 	mov	r1, r7
  472dec:	e3a02000 	mov	r2, #0	; 0x0
  472df0:	eb0c3f9b 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  472df4:	e30f3fff 	movw	r3, #65535	; 0xffff
  472df8:	e1550003 	cmp	r5, r3
  472dfc:	0a000009 	beq	472e28 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x218>
  472e00:	e5940160 	ldr	r0, [r4, #352]
  472e04:	e3500000 	cmp	r0, #0	; 0x0
  472e08:	0a000095 	beq	473064 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x454>
  472e0c:	eef67a00 	fconsts	s15, #96
  472e10:	e28d3030 	add	r3, sp, #48	; 0x30
  472e14:	e1a01005 	mov	r1, r5
  472e18:	e3a02000 	mov	r2, #0	; 0x0
  472e1c:	ee17ca90 	fmrs	ip, s15
  472e20:	e523c00c 	str	ip, [r3, #-12]!
  472e24:	eb0c3ea9 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  472e28:	e59d402c 	ldr	r4, [sp, #44]
  472e2c:	e3540000 	cmp	r4, #0	; 0x0
  472e30:	0a000081 	beq	47303c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x42c>
  472e34:	e3a01000 	mov	r1, #0	; 0x0
  472e38:	e1a00004 	mov	r0, r4
  472e3c:	e1a02001 	mov	r2, r1
  472e40:	eb0baf28 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  472e44:	e1a00004 	mov	r0, r4
  472e48:	e3a01001 	mov	r1, #1	; 0x1
  472e4c:	e3a02000 	mov	r2, #0	; 0x0
  472e50:	eb0baf24 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  472e54:	e1a00004 	mov	r0, r4
  472e58:	e3a01002 	mov	r1, #2	; 0x2
  472e5c:	e3a02000 	mov	r2, #0	; 0x0
  472e60:	eb0baf20 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  472e64:	e1a00006 	mov	r0, r6
  472e68:	ebfe06cf 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  472e6c:	e28dd030 	add	sp, sp, #48	; 0x30
  472e70:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  472e74:	e59f8214 	ldr	r8, [pc, #532]	; 473090 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x480>
  472e78:	e3a010a6 	mov	r1, #166	; 0xa6
  472e7c:	e59fa210 	ldr	sl, [pc, #528]	; 473094 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x484>
  472e80:	e59f9210 	ldr	r9, [pc, #528]	; 473098 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x488>
  472e84:	e08f8008 	add	r8, pc, r8
  472e88:	e08fa00a 	add	sl, pc, sl
  472e8c:	e1a00008 	mov	r0, r8
  472e90:	e08f9009 	add	r9, pc, r9
  472e94:	e1a0200a 	mov	r2, sl
  472e98:	e1a03009 	mov	r3, r9
  472e9c:	ebfbf937 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472ea0:	e5945160 	ldr	r5, [r4, #352]
  472ea4:	e3550000 	cmp	r5, #0	; 0x0
  472ea8:	e1a07005 	mov	r7, r5
  472eac:	1affff8d 	bne	472ce8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0xd8>
  472eb0:	e1a00008 	mov	r0, r8
  472eb4:	e1a0200a 	mov	r2, sl
  472eb8:	e1a03009 	mov	r3, r9
  472ebc:	e3a010a6 	mov	r1, #166	; 0xa6
  472ec0:	ebfbf92e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472ec4:	e5945160 	ldr	r5, [r4, #352]
  472ec8:	eaffff86 	b	472ce8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0xd8>
  472ecc:	e59f01c8 	ldr	r0, [pc, #456]	; 47309c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x48c>
  472ed0:	e3a010a6 	mov	r1, #166	; 0xa6
  472ed4:	e59f21c4 	ldr	r2, [pc, #452]	; 4730a0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x490>
  472ed8:	e59f31c4 	ldr	r3, [pc, #452]	; 4730a4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x494>
  472edc:	e08f0000 	add	r0, pc, r0
  472ee0:	e08f2002 	add	r2, pc, r2
  472ee4:	e08f3003 	add	r3, pc, r3
  472ee8:	ebfbf924 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472eec:	e5950004 	ldr	r0, [r5, #4]
  472ef0:	eaffff7f 	b	472cf4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0xe4>
  472ef4:	e59f81ac 	ldr	r8, [pc, #428]	; 4730a8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x498>
  472ef8:	e3a010a6 	mov	r1, #166	; 0xa6
  472efc:	e59fa1a8 	ldr	sl, [pc, #424]	; 4730ac <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x49c>
  472f00:	e59f91a8 	ldr	r9, [pc, #424]	; 4730b0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4a0>
  472f04:	e08f8008 	add	r8, pc, r8
  472f08:	e08fa00a 	add	sl, pc, sl
  472f0c:	e1a00008 	mov	r0, r8
  472f10:	e08f9009 	add	r9, pc, r9
  472f14:	e1a0200a 	mov	r2, sl
  472f18:	e1a03009 	mov	r3, r9
  472f1c:	ebfbf917 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472f20:	e5945160 	ldr	r5, [r4, #352]
  472f24:	e3550000 	cmp	r5, #0	; 0x0
  472f28:	e1a07005 	mov	r7, r5
  472f2c:	1affff82 	bne	472d3c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x12c>
  472f30:	e1a00008 	mov	r0, r8
  472f34:	e1a0200a 	mov	r2, sl
  472f38:	e1a03009 	mov	r3, r9
  472f3c:	e3a010a6 	mov	r1, #166	; 0xa6
  472f40:	ebfbf90e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472f44:	e5945160 	ldr	r5, [r4, #352]
  472f48:	eaffff7b 	b	472d3c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x12c>
  472f4c:	e59f0160 	ldr	r0, [pc, #352]	; 4730b4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4a4>
  472f50:	e3a010a6 	mov	r1, #166	; 0xa6
  472f54:	e59f215c 	ldr	r2, [pc, #348]	; 4730b8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4a8>
  472f58:	e59f315c 	ldr	r3, [pc, #348]	; 4730bc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4ac>
  472f5c:	e08f0000 	add	r0, pc, r0
  472f60:	e08f2002 	add	r2, pc, r2
  472f64:	e08f3003 	add	r3, pc, r3
  472f68:	ebfbf904 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472f6c:	e5950004 	ldr	r0, [r5, #4]
  472f70:	eaffff74 	b	472d48 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x138>
  472f74:	e59f0144 	ldr	r0, [pc, #324]	; 4730c0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4b0>
  472f78:	e3a010a6 	mov	r1, #166	; 0xa6
  472f7c:	e59f2140 	ldr	r2, [pc, #320]	; 4730c4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4b4>
  472f80:	e59f3140 	ldr	r3, [pc, #320]	; 4730c8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4b8>
  472f84:	e08f0000 	add	r0, pc, r0
  472f88:	e08f2002 	add	r2, pc, r2
  472f8c:	e08f3003 	add	r3, pc, r3
  472f90:	ebfbf8fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472f94:	e5945160 	ldr	r5, [r4, #352]
  472f98:	eaffff7b 	b	472d8c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x17c>
  472f9c:	e59f0128 	ldr	r0, [pc, #296]	; 4730cc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4bc>
  472fa0:	e3a010a6 	mov	r1, #166	; 0xa6
  472fa4:	e59f2124 	ldr	r2, [pc, #292]	; 4730d0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4c0>
  472fa8:	e59f3124 	ldr	r3, [pc, #292]	; 4730d4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4c4>
  472fac:	e08f0000 	add	r0, pc, r0
  472fb0:	e08f2002 	add	r2, pc, r2
  472fb4:	e08f3003 	add	r3, pc, r3
  472fb8:	ebfbf8f0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472fbc:	e5950004 	ldr	r0, [r5, #4]
  472fc0:	eaffff74 	b	472d98 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x188>
  472fc4:	e59f010c 	ldr	r0, [pc, #268]	; 4730d8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4c8>
  472fc8:	e3a010a6 	mov	r1, #166	; 0xa6
  472fcc:	e59f2108 	ldr	r2, [pc, #264]	; 4730dc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4cc>
  472fd0:	e59f3108 	ldr	r3, [pc, #264]	; 4730e0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4d0>
  472fd4:	e08f0000 	add	r0, pc, r0
  472fd8:	e08f2002 	add	r2, pc, r2
  472fdc:	e08f3003 	add	r3, pc, r3
  472fe0:	ebfbf8e6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  472fe4:	e5945160 	ldr	r5, [r4, #352]
  472fe8:	eaffff72 	b	472db8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x1a8>
  472fec:	e59f00f0 	ldr	r0, [pc, #240]	; 4730e4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4d4>
  472ff0:	e3a010a6 	mov	r1, #166	; 0xa6
  472ff4:	e59f20ec 	ldr	r2, [pc, #236]	; 4730e8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4d8>
  472ff8:	e59f30ec 	ldr	r3, [pc, #236]	; 4730ec <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4dc>
  472ffc:	e08f0000 	add	r0, pc, r0
  473000:	e08f2002 	add	r2, pc, r2
  473004:	e08f3003 	add	r3, pc, r3
  473008:	ebfbf8dc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47300c:	e5950004 	ldr	r0, [r5, #4]
  473010:	eaffff6b 	b	472dc4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x1b4>
  473014:	e59f00d4 	ldr	r0, [pc, #212]	; 4730f0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4e0>
  473018:	e3a010a6 	mov	r1, #166	; 0xa6
  47301c:	e59f20d0 	ldr	r2, [pc, #208]	; 4730f4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4e4>
  473020:	e59f30d0 	ldr	r3, [pc, #208]	; 4730f8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4e8>
  473024:	e08f0000 	add	r0, pc, r0
  473028:	e08f2002 	add	r2, pc, r2
  47302c:	e08f3003 	add	r3, pc, r3
  473030:	ebfbf8d2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473034:	e5940160 	ldr	r0, [r4, #352]
  473038:	eaffff69 	b	472de4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x1d4>
  47303c:	e59f00b8 	ldr	r0, [pc, #184]	; 4730fc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4ec>
  473040:	e3a010a6 	mov	r1, #166	; 0xa6
  473044:	e59f20b4 	ldr	r2, [pc, #180]	; 473100 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4f0>
  473048:	e59f30b4 	ldr	r3, [pc, #180]	; 473104 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4f4>
  47304c:	e08f0000 	add	r0, pc, r0
  473050:	e08f2002 	add	r2, pc, r2
  473054:	e08f3003 	add	r3, pc, r3
  473058:	ebfbf8c8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47305c:	e59d402c 	ldr	r4, [sp, #44]
  473060:	eaffff73 	b	472e34 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x224>
  473064:	e59f009c 	ldr	r0, [pc, #156]	; 473108 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4f8>
  473068:	e3a010a6 	mov	r1, #166	; 0xa6
  47306c:	e59f2098 	ldr	r2, [pc, #152]	; 47310c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x4fc>
  473070:	e59f3098 	ldr	r3, [pc, #152]	; 473110 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x500>
  473074:	e08f0000 	add	r0, pc, r0
  473078:	e08f2002 	add	r2, pc, r2
  47307c:	e08f3003 	add	r3, pc, r3
  473080:	ebfbf8be 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  473084:	e5940160 	ldr	r0, [r4, #352]
  473088:	eaffff5f 	b	472e0c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x1fc>
  47308c:	00a1702c 	.word	0x00a1702c
  473090:	008b6f10 	.word	0x008b6f10
  473094:	008c68ac 	.word	0x008c68ac
  473098:	008b6f40 	.word	0x008b6f40
  47309c:	008b6eb8 	.word	0x008b6eb8
  4730a0:	008c6674 	.word	0x008c6674
  4730a4:	008b6eec 	.word	0x008b6eec
  4730a8:	008b6e90 	.word	0x008b6e90
  4730ac:	008c682c 	.word	0x008c682c
  4730b0:	008b6ec0 	.word	0x008b6ec0
  4730b4:	008b6e38 	.word	0x008b6e38
  4730b8:	008c65f4 	.word	0x008c65f4
  4730bc:	008b6e6c 	.word	0x008b6e6c
  4730c0:	008b6e10 	.word	0x008b6e10
  4730c4:	008c67ac 	.word	0x008c67ac
  4730c8:	008b6e44 	.word	0x008b6e44
  4730cc:	008b6de8 	.word	0x008b6de8
  4730d0:	008c65a4 	.word	0x008c65a4
  4730d4:	008b6e1c 	.word	0x008b6e1c
  4730d8:	008b6dc0 	.word	0x008b6dc0
  4730dc:	008c675c 	.word	0x008c675c
  4730e0:	008b6df4 	.word	0x008b6df4
  4730e4:	008b6d98 	.word	0x008b6d98
  4730e8:	008c6554 	.word	0x008c6554
  4730ec:	008b6dcc 	.word	0x008b6dcc
  4730f0:	008b6d70 	.word	0x008b6d70
  4730f4:	008c670c 	.word	0x008c670c
  4730f8:	008b6da4 	.word	0x008b6da4
  4730fc:	008b6d48 	.word	0x008b6d48
  473100:	008c67b0 	.word	0x008c67b0
  473104:	008b6d7c 	.word	0x008b6d7c
  473108:	008b6d20 	.word	0x008b6d20
  47310c:	008c66bc 	.word	0x008c66bc
  473110:	008b6d54 	.word	0x008b6d54
