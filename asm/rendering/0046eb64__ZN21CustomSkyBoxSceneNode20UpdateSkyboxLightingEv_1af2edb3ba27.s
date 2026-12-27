/* _ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv
 * CustomSkyBoxSceneNode::UpdateSkyboxLighting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13183
 * Address: 0x0046eb64  Size: 0x480
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 13183
 * Status: analysis listing
 */

0046eb64 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv>:
  46eb64:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  46eb68:	e5905160 	ldr	r5, [r0, #352]
  46eb6c:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  46eb70:	e1a04000 	mov	r4, r0
  46eb74:	e3550000 	cmp	r5, #0	; 0x0
  46eb78:	11a06005 	movne	r6, r5
  46eb7c:	0a00007a 	beq	46ed6c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x208>
  46eb80:	e5950004 	ldr	r0, [r5, #4]
  46eb84:	e3500000 	cmp	r0, #0	; 0x0
  46eb88:	0a00008f 	beq	46edcc <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x268>
  46eb8c:	e3a02000 	mov	r2, #0	; 0x0
  46eb90:	e3a01006 	mov	r1, #6	; 0x6
  46eb94:	e1a03002 	mov	r3, r2
  46eb98:	eb0b7d80 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  46eb9c:	eddf7ae0 	flds	s15, [pc, #896]
  46eba0:	edcd7a0e 	fsts	s15, [sp, #56]
  46eba4:	edcd7a0c 	fsts	s15, [sp, #48]
  46eba8:	edcd7a0d 	fsts	s15, [sp, #52]
  46ebac:	eef77a00 	fconsts	s15, #112
  46ebb0:	e3a02000 	mov	r2, #0	; 0x0
  46ebb4:	e28d3030 	add	r3, sp, #48	; 0x30
  46ebb8:	edcd7a0f 	fsts	s15, [sp, #60]
  46ebbc:	e1a01000 	mov	r1, r0
  46ebc0:	e1a00006 	mov	r0, r6
  46ebc4:	eb0c4ff0 	bl	782b8c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46ebc8:	e5945160 	ldr	r5, [r4, #352]
  46ebcc:	e3550000 	cmp	r5, #0	; 0x0
  46ebd0:	11a06005 	movne	r6, r5
  46ebd4:	0a000086 	beq	46edf4 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x290>
  46ebd8:	e5950004 	ldr	r0, [r5, #4]
  46ebdc:	e3500000 	cmp	r0, #0	; 0x0
  46ebe0:	0a00009b 	beq	46ee54 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x2f0>
  46ebe4:	e3a02000 	mov	r2, #0	; 0x0
  46ebe8:	e3a01005 	mov	r1, #5	; 0x5
  46ebec:	e1a03002 	mov	r3, r2
  46ebf0:	eb0b7d6a 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  46ebf4:	eddf7aca 	flds	s15, [pc, #808]
  46ebf8:	edcd7a0a 	fsts	s15, [sp, #40]
  46ebfc:	edcd7a08 	fsts	s15, [sp, #32]
  46ec00:	edcd7a09 	fsts	s15, [sp, #36]
  46ec04:	eef77a00 	fconsts	s15, #112
  46ec08:	e3a02000 	mov	r2, #0	; 0x0
  46ec0c:	e28d3020 	add	r3, sp, #32	; 0x20
  46ec10:	edcd7a0b 	fsts	s15, [sp, #44]
  46ec14:	e1a01000 	mov	r1, r0
  46ec18:	e1a00006 	mov	r0, r6
  46ec1c:	eb0c4fda 	bl	782b8c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46ec20:	e594316c 	ldr	r3, [r4, #364]
  46ec24:	e28d0044 	add	r0, sp, #68	; 0x44
  46ec28:	e3a02000 	mov	r2, #0	; 0x0
  46ec2c:	e1a01003 	mov	r1, r3
  46ec30:	e5933000 	ldr	r3, [r3]
  46ec34:	e1a0e00f 	mov	lr, pc
  46ec38:	e593f08c 	ldr	pc, [r3, #140]
  46ec3c:	e59d5044 	ldr	r5, [sp, #68]
  46ec40:	e3550000 	cmp	r5, #0	; 0x0
  46ec44:	0a000002 	beq	46ec54 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0xf0>
  46ec48:	e1a00005 	mov	r0, r5
  46ec4c:	e3a01001 	mov	r1, #1	; 0x1
  46ec50:	ebfc5ffa 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ec54:	e5940160 	ldr	r0, [r4, #352]
  46ec58:	e5845160 	str	r5, [r4, #352]
  46ec5c:	e3500000 	cmp	r0, #0	; 0x0
  46ec60:	0a000000 	beq	46ec68 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x104>
  46ec64:	ebfec02e 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46ec68:	e59d0044 	ldr	r0, [sp, #68]
  46ec6c:	e3500000 	cmp	r0, #0	; 0x0
  46ec70:	0a000000 	beq	46ec78 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x114>
  46ec74:	ebfec02a 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46ec78:	e5942178 	ldr	r2, [r4, #376]
  46ec7c:	e5943174 	ldr	r3, [r4, #372]
  46ec80:	e1530002 	cmp	r3, r2
  46ec84:	0a000036 	beq	46ed64 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x200>
  46ec88:	e5933000 	ldr	r3, [r3]
  46ec8c:	e28d0040 	add	r0, sp, #64	; 0x40
  46ec90:	e3a02000 	mov	r2, #0	; 0x0
  46ec94:	e1a01003 	mov	r1, r3
  46ec98:	e5933000 	ldr	r3, [r3]
  46ec9c:	e1a0e00f 	mov	lr, pc
  46eca0:	e593f08c 	ldr	pc, [r3, #140]
  46eca4:	e59d4040 	ldr	r4, [sp, #64]
  46eca8:	e3540000 	cmp	r4, #0	; 0x0
  46ecac:	11a05004 	movne	r5, r4
  46ecb0:	0a000085 	beq	46eecc <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x368>
  46ecb4:	e5940004 	ldr	r0, [r4, #4]
  46ecb8:	e3500000 	cmp	r0, #0	; 0x0
  46ecbc:	0a000078 	beq	46eea4 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x340>
  46ecc0:	e3a02000 	mov	r2, #0	; 0x0
  46ecc4:	e3a01006 	mov	r1, #6	; 0x6
  46ecc8:	e1a03002 	mov	r3, r2
  46eccc:	eb0b7d33 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  46ecd0:	eddf7a94 	flds	s15, [pc, #592]
  46ecd4:	edcd7a06 	fsts	s15, [sp, #24]
  46ecd8:	edcd7a04 	fsts	s15, [sp, #16]
  46ecdc:	edcd7a05 	fsts	s15, [sp, #20]
  46ece0:	eef77a00 	fconsts	s15, #112
  46ece4:	e3a02000 	mov	r2, #0	; 0x0
  46ece8:	e28d3010 	add	r3, sp, #16	; 0x10
  46ecec:	edcd7a07 	fsts	s15, [sp, #28]
  46ecf0:	e1a01000 	mov	r1, r0
  46ecf4:	e1a00005 	mov	r0, r5
  46ecf8:	eb0c4fa3 	bl	782b8c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46ecfc:	e59d4040 	ldr	r4, [sp, #64]
  46ed00:	e3540000 	cmp	r4, #0	; 0x0
  46ed04:	11a05004 	movne	r5, r4
  46ed08:	0a00009f 	beq	46ef8c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x428>
  46ed0c:	e5940004 	ldr	r0, [r4, #4]
  46ed10:	e3500000 	cmp	r0, #0	; 0x0
  46ed14:	0a000058 	beq	46ee7c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x318>
  46ed18:	e3a02000 	mov	r2, #0	; 0x0
  46ed1c:	e3a01005 	mov	r1, #5	; 0x5
  46ed20:	e1a03002 	mov	r3, r2
  46ed24:	eb0b7d1d 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  46ed28:	eddf7a7e 	flds	s15, [pc, #504]
  46ed2c:	edcd7a02 	fsts	s15, [sp, #8]
  46ed30:	edcd7a00 	fsts	s15, [sp]
  46ed34:	edcd7a01 	fsts	s15, [sp, #4]
  46ed38:	eef77a00 	fconsts	s15, #112
  46ed3c:	e3a02000 	mov	r2, #0	; 0x0
  46ed40:	e1a0300d 	mov	r3, sp
  46ed44:	edcd7a03 	fsts	s15, [sp, #12]
  46ed48:	e1a01000 	mov	r1, r0
  46ed4c:	e1a00005 	mov	r0, r5
  46ed50:	eb0c4f8d 	bl	782b8c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46ed54:	e59d0040 	ldr	r0, [sp, #64]
  46ed58:	e3500000 	cmp	r0, #0	; 0x0
  46ed5c:	0a000000 	beq	46ed64 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x200>
  46ed60:	ebfebfef 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46ed64:	e28dd04c 	add	sp, sp, #76	; 0x4c
  46ed68:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  46ed6c:	e59f71b8 	ldr	r7, [pc, #440]	; 46ef2c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3c8>
  46ed70:	e3a010a6 	mov	r1, #166	; 0xa6
  46ed74:	e59f81b4 	ldr	r8, [pc, #436]	; 46ef30 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3cc>
  46ed78:	e59fa1b4 	ldr	sl, [pc, #436]	; 46ef34 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3d0>
  46ed7c:	e08f7007 	add	r7, pc, r7
  46ed80:	e08f8008 	add	r8, pc, r8
  46ed84:	e1a00007 	mov	r0, r7
  46ed88:	e08fa00a 	add	sl, pc, sl
  46ed8c:	e1a02008 	mov	r2, r8
  46ed90:	e1a0300a 	mov	r3, sl
  46ed94:	ebfc0979 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ed98:	e5945160 	ldr	r5, [r4, #352]
  46ed9c:	e3550000 	cmp	r5, #0	; 0x0
  46eda0:	e1a06005 	mov	r6, r5
  46eda4:	1affff75 	bne	46eb80 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x1c>
  46eda8:	e1a00007 	mov	r0, r7
  46edac:	e1a02008 	mov	r2, r8
  46edb0:	e1a0300a 	mov	r3, sl
  46edb4:	e3a010a6 	mov	r1, #166	; 0xa6
  46edb8:	ebfc0970 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46edbc:	e5945160 	ldr	r5, [r4, #352]
  46edc0:	e5950004 	ldr	r0, [r5, #4]
  46edc4:	e3500000 	cmp	r0, #0	; 0x0
  46edc8:	1affff6f 	bne	46eb8c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x28>
  46edcc:	e59f0164 	ldr	r0, [pc, #356]	; 46ef38 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3d4>
  46edd0:	e3a010a6 	mov	r1, #166	; 0xa6
  46edd4:	e59f2160 	ldr	r2, [pc, #352]	; 46ef3c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3d8>
  46edd8:	e59f3160 	ldr	r3, [pc, #352]	; 46ef40 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3dc>
  46eddc:	e08f0000 	add	r0, pc, r0
  46ede0:	e08f2002 	add	r2, pc, r2
  46ede4:	e08f3003 	add	r3, pc, r3
  46ede8:	ebfc0964 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46edec:	e5950004 	ldr	r0, [r5, #4]
  46edf0:	eaffff65 	b	46eb8c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x28>
  46edf4:	e59f7148 	ldr	r7, [pc, #328]	; 46ef44 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3e0>
  46edf8:	e3a010a6 	mov	r1, #166	; 0xa6
  46edfc:	e59f8144 	ldr	r8, [pc, #324]	; 46ef48 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3e4>
  46ee00:	e59fa144 	ldr	sl, [pc, #324]	; 46ef4c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3e8>
  46ee04:	e08f7007 	add	r7, pc, r7
  46ee08:	e08f8008 	add	r8, pc, r8
  46ee0c:	e1a00007 	mov	r0, r7
  46ee10:	e08fa00a 	add	sl, pc, sl
  46ee14:	e1a02008 	mov	r2, r8
  46ee18:	e1a0300a 	mov	r3, sl
  46ee1c:	ebfc0957 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ee20:	e5945160 	ldr	r5, [r4, #352]
  46ee24:	e3550000 	cmp	r5, #0	; 0x0
  46ee28:	e1a06005 	mov	r6, r5
  46ee2c:	1affff69 	bne	46ebd8 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x74>
  46ee30:	e1a00007 	mov	r0, r7
  46ee34:	e1a02008 	mov	r2, r8
  46ee38:	e1a0300a 	mov	r3, sl
  46ee3c:	e3a010a6 	mov	r1, #166	; 0xa6
  46ee40:	ebfc094e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ee44:	e5945160 	ldr	r5, [r4, #352]
  46ee48:	e5950004 	ldr	r0, [r5, #4]
  46ee4c:	e3500000 	cmp	r0, #0	; 0x0
  46ee50:	1affff63 	bne	46ebe4 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x80>
  46ee54:	e59f00f4 	ldr	r0, [pc, #244]	; 46ef50 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3ec>
  46ee58:	e3a010a6 	mov	r1, #166	; 0xa6
  46ee5c:	e59f20f0 	ldr	r2, [pc, #240]	; 46ef54 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3f0>
  46ee60:	e59f30f0 	ldr	r3, [pc, #240]	; 46ef58 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3f4>
  46ee64:	e08f0000 	add	r0, pc, r0
  46ee68:	e08f2002 	add	r2, pc, r2
  46ee6c:	e08f3003 	add	r3, pc, r3
  46ee70:	ebfc0942 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ee74:	e5950004 	ldr	r0, [r5, #4]
  46ee78:	eaffff59 	b	46ebe4 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x80>
  46ee7c:	e59f00d8 	ldr	r0, [pc, #216]	; 46ef5c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3f8>
  46ee80:	e3a010a6 	mov	r1, #166	; 0xa6
  46ee84:	e59f20d4 	ldr	r2, [pc, #212]	; 46ef60 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x3fc>
  46ee88:	e59f30d4 	ldr	r3, [pc, #212]	; 46ef64 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x400>
  46ee8c:	e08f0000 	add	r0, pc, r0
  46ee90:	e08f2002 	add	r2, pc, r2
  46ee94:	e08f3003 	add	r3, pc, r3
  46ee98:	ebfc0938 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ee9c:	e5940004 	ldr	r0, [r4, #4]
  46eea0:	eaffff9c 	b	46ed18 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x1b4>
  46eea4:	e59f00bc 	ldr	r0, [pc, #188]	; 46ef68 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x404>
  46eea8:	e3a010a6 	mov	r1, #166	; 0xa6
  46eeac:	e59f20b8 	ldr	r2, [pc, #184]	; 46ef6c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x408>
  46eeb0:	e59f30b8 	ldr	r3, [pc, #184]	; 46ef70 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x40c>
  46eeb4:	e08f0000 	add	r0, pc, r0
  46eeb8:	e08f2002 	add	r2, pc, r2
  46eebc:	e08f3003 	add	r3, pc, r3
  46eec0:	ebfc092e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46eec4:	e5940004 	ldr	r0, [r4, #4]
  46eec8:	eaffff7c 	b	46ecc0 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x15c>
  46eecc:	e59f70a0 	ldr	r7, [pc, #160]	; 46ef74 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x410>
  46eed0:	e3a010a6 	mov	r1, #166	; 0xa6
  46eed4:	e59f609c 	ldr	r6, [pc, #156]	; 46ef78 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x414>
  46eed8:	e59f809c 	ldr	r8, [pc, #156]	; 46ef7c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x418>
  46eedc:	e08f7007 	add	r7, pc, r7
  46eee0:	e08f6006 	add	r6, pc, r6
  46eee4:	e1a00007 	mov	r0, r7
  46eee8:	e08f8008 	add	r8, pc, r8
  46eeec:	e1a02006 	mov	r2, r6
  46eef0:	e1a03008 	mov	r3, r8
  46eef4:	ebfc0921 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46eef8:	e59d4040 	ldr	r4, [sp, #64]
  46eefc:	e3540000 	cmp	r4, #0	; 0x0
  46ef00:	e1a05004 	mov	r5, r4
  46ef04:	1affff6a 	bne	46ecb4 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x150>
  46ef08:	e1a00007 	mov	r0, r7
  46ef0c:	e1a02006 	mov	r2, r6
  46ef10:	e1a03008 	mov	r3, r8
  46ef14:	e3a010a6 	mov	r1, #166	; 0xa6
  46ef18:	ebfc0918 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46ef1c:	e59d4040 	ldr	r4, [sp, #64]
  46ef20:	eaffff63 	b	46ecb4 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x150>
  46ef24:	3f4ccccd 	.word	0x3f4ccccd
  46ef28:	3f666666 	.word	0x3f666666
  46ef2c:	008bb018 	.word	0x008bb018
  46ef30:	008ca9b4 	.word	0x008ca9b4
  46ef34:	008bb048 	.word	0x008bb048
  46ef38:	008bafb8 	.word	0x008bafb8
  46ef3c:	008ca774 	.word	0x008ca774
  46ef40:	008bafec 	.word	0x008bafec
  46ef44:	008baf90 	.word	0x008baf90
  46ef48:	008ca92c 	.word	0x008ca92c
  46ef4c:	008bafc0 	.word	0x008bafc0
  46ef50:	008baf30 	.word	0x008baf30
  46ef54:	008ca6ec 	.word	0x008ca6ec
  46ef58:	008baf64 	.word	0x008baf64
  46ef5c:	008baf08 	.word	0x008baf08
  46ef60:	008ca6c4 	.word	0x008ca6c4
  46ef64:	008baf3c 	.word	0x008baf3c
  46ef68:	008baee0 	.word	0x008baee0
  46ef6c:	008ca69c 	.word	0x008ca69c
  46ef70:	008baf14 	.word	0x008baf14
  46ef74:	008baeb8 	.word	0x008baeb8
  46ef78:	008ca854 	.word	0x008ca854
  46ef7c:	008baee8 	.word	0x008baee8
  46ef80:	008badf8 	.word	0x008badf8
  46ef84:	008ca794 	.word	0x008ca794
  46ef88:	008bae28 	.word	0x008bae28
  46ef8c:	e51f7014 	ldr	r7, [pc, #-20]	; 46ef80 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x41c>
  46ef90:	e3a010a6 	mov	r1, #166	; 0xa6
  46ef94:	e51f6018 	ldr	r6, [pc, #-24]	; 46ef84 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x420>
  46ef98:	e51f8018 	ldr	r8, [pc, #-24]	; 46ef88 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x424>
  46ef9c:	e08f7007 	add	r7, pc, r7
  46efa0:	e08f6006 	add	r6, pc, r6
  46efa4:	e1a00007 	mov	r0, r7
  46efa8:	e08f8008 	add	r8, pc, r8
  46efac:	e1a02006 	mov	r2, r6
  46efb0:	e1a03008 	mov	r3, r8
  46efb4:	ebfc08f1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46efb8:	e59d4040 	ldr	r4, [sp, #64]
  46efbc:	e3540000 	cmp	r4, #0	; 0x0
  46efc0:	e1a05004 	mov	r5, r4
  46efc4:	1affff50 	bne	46ed0c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x1a8>
  46efc8:	e1a00007 	mov	r0, r7
  46efcc:	e1a02006 	mov	r2, r6
  46efd0:	e1a03008 	mov	r3, r8
  46efd4:	e3a010a6 	mov	r1, #166	; 0xa6
  46efd8:	ebfc08e8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46efdc:	e59d4040 	ldr	r4, [sp, #64]
  46efe0:	eaffff49 	b	46ed0c <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv+0x1a8>
