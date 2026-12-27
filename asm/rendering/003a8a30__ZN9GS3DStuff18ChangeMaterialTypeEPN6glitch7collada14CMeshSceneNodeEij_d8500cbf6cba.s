/* _ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij
 * GS3DStuff::ChangeMaterialType(glitch::collada::CMeshSceneNode*, int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34785
 * Address: 0x003a8a30  Size: 0x5b8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 34785
 * Status: analysis listing
 */

003a8a30 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>:
  3a8a30:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a8a34:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  3a8a38:	e1a04000 	mov	r4, r0
  3a8a3c:	e1a07001 	mov	r7, r1
  3a8a40:	e1a06002 	mov	r6, r2
  3a8a44:	ebffa2df 	bl	3915c8 <_Z14GetVideoDriverv>
  3a8a48:	e28da050 	add	sl, sp, #80	; 0x50
  3a8a4c:	e5943000 	ldr	r3, [r4]
  3a8a50:	e3a0c000 	mov	ip, #0	; 0x0
  3a8a54:	e1a01004 	mov	r1, r4
  3a8a58:	e1a02007 	mov	r2, r7
  3a8a5c:	e59080c4 	ldr	r8, [r0, #196]
  3a8a60:	e1a0000a 	mov	r0, sl
  3a8a64:	e58dc054 	str	ip, [sp, #84]
  3a8a68:	e1a0e00f 	mov	lr, pc
  3a8a6c:	e593f08c 	ldr	pc, [r3, #140]
  3a8a70:	e59d5050 	ldr	r5, [sp, #80]
  3a8a74:	e3550000 	cmp	r5, #0	; 0x0
  3a8a78:	0a0000c1 	beq	3a8d84 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x354>
  3a8a7c:	e5950004 	ldr	r0, [r5, #4]
  3a8a80:	e3500000 	cmp	r0, #0	; 0x0
  3a8a84:	0a0000e5 	beq	3a8e20 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x3f0>
  3a8a88:	e3a02000 	mov	r2, #0	; 0x0
  3a8a8c:	e3a01002 	mov	r1, #2	; 0x2
  3a8a90:	e1a03002 	mov	r3, r2
  3a8a94:	eb0e95c1 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3a8a98:	e3560000 	cmp	r6, #0	; 0x0
  3a8a9c:	e3a03000 	mov	r3, #0	; 0x0
  3a8aa0:	e58d304c 	str	r3, [sp, #76]
  3a8aa4:	e1a0b000 	mov	fp, r0
  3a8aa8:	0a000080 	beq	3a8cb0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x280>
  3a8aac:	e5983018 	ldr	r3, [r8, #24]
  3a8ab0:	e6ff6076 	uxth	r6, r6
  3a8ab4:	e598201c 	ldr	r2, [r8, #28]
  3a8ab8:	e0632002 	rsb	r2, r3, r2
  3a8abc:	e15601c2 	cmp	r6, r2, asr #3
  3a8ac0:	30836186 	addcc	r6, r3, r6, lsl #3
  3a8ac4:	259f3494 	ldrcs	r3, [pc, #1172]	; 3a8f60 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x530>
  3a8ac8:	279f6003 	ldrcs	r6, [pc, r3]
  3a8acc:	e5960000 	ldr	r0, [r6]
  3a8ad0:	e3500000 	cmp	r0, #0	; 0x0
  3a8ad4:	e58d003c 	str	r0, [sp, #60]
  3a8ad8:	0a000001 	beq	3a8ae4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0xb4>
  3a8adc:	e3a01001 	mov	r1, #1	; 0x1
  3a8ae0:	ebff7856 	bl	386c40 <__aeabi_uwrite8+0x610>
  3a8ae4:	e3a02000 	mov	r2, #0	; 0x0
  3a8ae8:	e28d5038 	add	r5, sp, #56	; 0x38
  3a8aec:	e28d803c 	add	r8, sp, #60	; 0x3c
  3a8af0:	e1a03002 	mov	r3, r2
  3a8af4:	e1a00005 	mov	r0, r5
  3a8af8:	e1a01008 	mov	r1, r8
  3a8afc:	e28d604c 	add	r6, sp, #76	; 0x4c
  3a8b00:	eb0e8b04 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  3a8b04:	e1a01005 	mov	r1, r5
  3a8b08:	e1a00006 	mov	r0, r6
  3a8b0c:	eb013022 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  3a8b10:	e1a00005 	mov	r0, r5
  3a8b14:	eb012fc2 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a8b18:	e1a00008 	mov	r0, r8
  3a8b1c:	eb013031 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a8b20:	e30f3fff 	movw	r3, #65535	; 0xffff
  3a8b24:	e15b0003 	cmp	fp, r3
  3a8b28:	028d8054 	addeq	r8, sp, #84	; 0x54
  3a8b2c:	0a000022 	beq	3a8bbc <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x18c>
  3a8b30:	e28d5034 	add	r5, sp, #52	; 0x34
  3a8b34:	e5943000 	ldr	r3, [r4]
  3a8b38:	e1a00005 	mov	r0, r5
  3a8b3c:	e1a01004 	mov	r1, r4
  3a8b40:	e1a02007 	mov	r2, r7
  3a8b44:	e1a0e00f 	mov	lr, pc
  3a8b48:	e593f08c 	ldr	pc, [r3, #140]
  3a8b4c:	e59d0034 	ldr	r0, [sp, #52]
  3a8b50:	e3500000 	cmp	r0, #0	; 0x0
  3a8b54:	0a0000d9 	beq	3a8ec0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x490>
  3a8b58:	e28d8054 	add	r8, sp, #84	; 0x54
  3a8b5c:	e1a0100b 	mov	r1, fp
  3a8b60:	e3a02000 	mov	r2, #0	; 0x0
  3a8b64:	e1a03008 	mov	r3, r8
  3a8b68:	eb0f75fc 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  3a8b6c:	e1a00005 	mov	r0, r5
  3a8b70:	eb012fab 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a8b74:	e59d504c 	ldr	r5, [sp, #76]
  3a8b78:	e3550000 	cmp	r5, #0	; 0x0
  3a8b7c:	0a0000d9 	beq	3a8ee8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x4b8>
  3a8b80:	e5950004 	ldr	r0, [r5, #4]
  3a8b84:	e3500000 	cmp	r0, #0	; 0x0
  3a8b88:	0a0000b8 	beq	3a8e70 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x440>
  3a8b8c:	e3a02000 	mov	r2, #0	; 0x0
  3a8b90:	e3a01002 	mov	r1, #2	; 0x2
  3a8b94:	e1a03002 	mov	r3, r2
  3a8b98:	eb0e9580 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3a8b9c:	e1a05000 	mov	r5, r0
  3a8ba0:	e59d004c 	ldr	r0, [sp, #76]
  3a8ba4:	e3500000 	cmp	r0, #0	; 0x0
  3a8ba8:	0a0000ba 	beq	3a8e98 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x468>
  3a8bac:	e1a01005 	mov	r1, r5
  3a8bb0:	e3a02000 	mov	r2, #0	; 0x0
  3a8bb4:	e1a03008 	mov	r3, r8
  3a8bb8:	eb0f6829 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3a8bbc:	e59d504c 	ldr	r5, [sp, #76]
  3a8bc0:	e3550000 	cmp	r5, #0	; 0x0
  3a8bc4:	11a09005 	movne	r9, r5
  3a8bc8:	0a00007c 	beq	3a8dc0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x390>
  3a8bcc:	e5950004 	ldr	r0, [r5, #4]
  3a8bd0:	e3500000 	cmp	r0, #0	; 0x0
  3a8bd4:	0a00006f 	beq	3a8d98 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x368>
  3a8bd8:	e3a02000 	mov	r2, #0	; 0x0
  3a8bdc:	e3a01006 	mov	r1, #6	; 0x6
  3a8be0:	e1a03002 	mov	r3, r2
  3a8be4:	eb0e956d 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3a8be8:	e3a02000 	mov	r2, #0	; 0x0
  3a8bec:	e28d3030 	add	r3, sp, #48	; 0x30
  3a8bf0:	e3e0c000 	mvn	ip, #0	; 0x0
  3a8bf4:	e5cdc033 	strb	ip, [sp, #51]
  3a8bf8:	e5cdc030 	strb	ip, [sp, #48]
  3a8bfc:	e5cdc031 	strb	ip, [sp, #49]
  3a8c00:	e5cdc032 	strb	ip, [sp, #50]
  3a8c04:	e1a01000 	mov	r1, r0
  3a8c08:	e1a00009 	mov	r0, r9
  3a8c0c:	eb0f6855 	bl	782d68 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  3a8c10:	e28d002c 	add	r0, sp, #44	; 0x2c
  3a8c14:	e1a01004 	mov	r1, r4
  3a8c18:	e5943000 	ldr	r3, [r4]
  3a8c1c:	e1a0e00f 	mov	lr, pc
  3a8c20:	e593f0f8 	ldr	pc, [r3, #248]
  3a8c24:	e59d002c 	ldr	r0, [sp, #44]
  3a8c28:	e3500000 	cmp	r0, #0	; 0x0
  3a8c2c:	0a000085 	beq	3a8e48 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x418>
  3a8c30:	e590c000 	ldr	ip, [r0]
  3a8c34:	e28d3058 	add	r3, sp, #88	; 0x58
  3a8c38:	e3a0e000 	mov	lr, #0	; 0x0
  3a8c3c:	e1a01007 	mov	r1, r7
  3a8c40:	e1a02006 	mov	r2, r6
  3a8c44:	e59cc020 	ldr	ip, [ip, #32]
  3a8c48:	e523e030 	str	lr, [r3, #-48]!
  3a8c4c:	e12fff3c 	blx	ip
  3a8c50:	e59d4028 	ldr	r4, [sp, #40]
  3a8c54:	e3540000 	cmp	r4, #0	; 0x0
  3a8c58:	0a000008 	beq	3a8c80 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x250>
  3a8c5c:	e1a00004 	mov	r0, r4
  3a8c60:	e3a01001 	mov	r1, #1	; 0x1
  3a8c64:	ebff7803 	bl	386c78 <__aeabi_uwrite8+0x648>
  3a8c68:	e3500000 	cmp	r0, #0	; 0x0
  3a8c6c:	1a000003 	bne	3a8c80 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x250>
  3a8c70:	e1a00004 	mov	r0, r4
  3a8c74:	eb0eb196 	bl	7552d4 <_ZN6glitch5video27CMaterialVertexAttributeMapD1Ev>
  3a8c78:	e1a00004 	mov	r0, r4
  3a8c7c:	ebff8e78 	bl	38c664 <_ZdlPv>
  3a8c80:	e59d002c 	ldr	r0, [sp, #44]
  3a8c84:	e3500000 	cmp	r0, #0	; 0x0
  3a8c88:	0a000000 	beq	3a8c90 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x260>
  3a8c8c:	ebff8252 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3a8c90:	e1a00006 	mov	r0, r6
  3a8c94:	eb012f62 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a8c98:	e1a0000a 	mov	r0, sl
  3a8c9c:	eb012f60 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a8ca0:	e1a00008 	mov	r0, r8
  3a8ca4:	eb012f40 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8ca8:	e28dd05c 	add	sp, sp, #92	; 0x5c
  3a8cac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a8cb0:	e59f12ac 	ldr	r1, [pc, #684]	; 3a8f64 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x534>
  3a8cb4:	e28d9014 	add	r9, sp, #20	; 0x14
  3a8cb8:	e1a02006 	mov	r2, r6
  3a8cbc:	e1a00009 	mov	r0, r9
  3a8cc0:	e08f1001 	add	r1, pc, r1
  3a8cc4:	e28d5044 	add	r5, sp, #68	; 0x44
  3a8cc8:	eb1020dd 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  3a8ccc:	e28d8048 	add	r8, sp, #72	; 0x48
  3a8cd0:	ebffa23c 	bl	3915c8 <_Z14GetVideoDriverv>
  3a8cd4:	e1a06000 	mov	r6, r0
  3a8cd8:	e1a00005 	mov	r0, r5
  3a8cdc:	eb01c43f 	bl	419de0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15c8>
  3a8ce0:	e59f3280 	ldr	r3, [pc, #640]	; 3a8f68 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x538>
  3a8ce4:	e1a02006 	mov	r2, r6
  3a8ce8:	e1a00008 	mov	r0, r8
  3a8cec:	e08f3003 	add	r3, pc, r3
  3a8cf0:	e1a01009 	mov	r1, r9
  3a8cf4:	e58d5000 	str	r5, [sp]
  3a8cf8:	eb1029b8 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  3a8cfc:	e59d3044 	ldr	r3, [sp, #68]
  3a8d00:	e3530000 	cmp	r3, #0	; 0x0
  3a8d04:	0a000003 	beq	3a8d18 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x2e8>
  3a8d08:	e5932000 	ldr	r2, [r3]
  3a8d0c:	e512000c 	ldr	r0, [r2, #-12]
  3a8d10:	e0830000 	add	r0, r3, r0
  3a8d14:	ebff8230 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3a8d18:	e3a02000 	mov	r2, #0	; 0x0
  3a8d1c:	e28d5040 	add	r5, sp, #64	; 0x40
  3a8d20:	e1a03002 	mov	r3, r2
  3a8d24:	e1a00005 	mov	r0, r5
  3a8d28:	e1a01008 	mov	r1, r8
  3a8d2c:	e28d604c 	add	r6, sp, #76	; 0x4c
  3a8d30:	eb0e8a78 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  3a8d34:	e1a01005 	mov	r1, r5
  3a8d38:	e1a00006 	mov	r0, r6
  3a8d3c:	eb012f96 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  3a8d40:	e1a00005 	mov	r0, r5
  3a8d44:	eb012f36 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a8d48:	e59d504c 	ldr	r5, [sp, #76]
  3a8d4c:	e3550000 	cmp	r5, #0	; 0x0
  3a8d50:	0a00006e 	beq	3a8f10 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x4e0>
  3a8d54:	e59d0048 	ldr	r0, [sp, #72]
  3a8d58:	e3500000 	cmp	r0, #0	; 0x0
  3a8d5c:	0a000075 	beq	3a8f38 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x508>
  3a8d60:	e59f1204 	ldr	r1, [pc, #516]	; 3a8f6c <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x53c>
  3a8d64:	e08f1001 	add	r1, pc, r1
  3a8d68:	eb0e94d7 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  3a8d6c:	e5c50008 	strb	r0, [r5, #8]
  3a8d70:	e1a00008 	mov	r0, r8
  3a8d74:	eb012f9b 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a8d78:	e1a00009 	mov	r0, r9
  3a8d7c:	eb1021f6 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  3a8d80:	eaffff66 	b	3a8b20 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0xf0>
  3a8d84:	e1a0000a 	mov	r0, sl
  3a8d88:	eb012f25 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3a8d8c:	e28d0054 	add	r0, sp, #84	; 0x54
  3a8d90:	eb012f05 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8d94:	eaffffc3 	b	3a8ca8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x278>
  3a8d98:	e59f01d0 	ldr	r0, [pc, #464]	; 3a8f70 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x540>
  3a8d9c:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8da0:	e59f21cc 	ldr	r2, [pc, #460]	; 3a8f74 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x544>
  3a8da4:	e59f31cc 	ldr	r3, [pc, #460]	; 3a8f78 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x548>
  3a8da8:	e08f0000 	add	r0, pc, r0
  3a8dac:	e08f2002 	add	r2, pc, r2
  3a8db0:	e08f3003 	add	r3, pc, r3
  3a8db4:	ebff2171 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8db8:	e5950004 	ldr	r0, [r5, #4]
  3a8dbc:	eaffff85 	b	3a8bd8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x1a8>
  3a8dc0:	e59fb1b4 	ldr	fp, [pc, #436]	; 3a8f7c <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x54c>
  3a8dc4:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8dc8:	e59fc1b0 	ldr	ip, [pc, #432]	; 3a8f80 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x550>
  3a8dcc:	e59f31b0 	ldr	r3, [pc, #432]	; 3a8f84 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x554>
  3a8dd0:	e08fb00b 	add	fp, pc, fp
  3a8dd4:	e08fc00c 	add	ip, pc, ip
  3a8dd8:	e1a0000b 	mov	r0, fp
  3a8ddc:	e08f3003 	add	r3, pc, r3
  3a8de0:	e1a0200c 	mov	r2, ip
  3a8de4:	e58dc008 	str	ip, [sp, #8]
  3a8de8:	e58d300c 	str	r3, [sp, #12]
  3a8dec:	ebff2163 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8df0:	e59d504c 	ldr	r5, [sp, #76]
  3a8df4:	e59dc008 	ldr	ip, [sp, #8]
  3a8df8:	e3550000 	cmp	r5, #0	; 0x0
  3a8dfc:	e1a09005 	mov	r9, r5
  3a8e00:	1affff71 	bne	3a8bcc <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x19c>
  3a8e04:	e1a0000b 	mov	r0, fp
  3a8e08:	e1a0200c 	mov	r2, ip
  3a8e0c:	e59d300c 	ldr	r3, [sp, #12]
  3a8e10:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8e14:	ebff2159 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8e18:	e59d504c 	ldr	r5, [sp, #76]
  3a8e1c:	eaffff6a 	b	3a8bcc <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x19c>
  3a8e20:	e59f0160 	ldr	r0, [pc, #352]	; 3a8f88 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x558>
  3a8e24:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8e28:	e59f215c 	ldr	r2, [pc, #348]	; 3a8f8c <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x55c>
  3a8e2c:	e59f315c 	ldr	r3, [pc, #348]	; 3a8f90 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x560>
  3a8e30:	e08f0000 	add	r0, pc, r0
  3a8e34:	e08f2002 	add	r2, pc, r2
  3a8e38:	e08f3003 	add	r3, pc, r3
  3a8e3c:	ebff214f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8e40:	e5950004 	ldr	r0, [r5, #4]
  3a8e44:	eaffff0f 	b	3a8a88 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x58>
  3a8e48:	e59f0144 	ldr	r0, [pc, #324]	; 3a8f94 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x564>
  3a8e4c:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8e50:	e59f2140 	ldr	r2, [pc, #320]	; 3a8f98 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x568>
  3a8e54:	e59f3140 	ldr	r3, [pc, #320]	; 3a8f9c <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x56c>
  3a8e58:	e08f0000 	add	r0, pc, r0
  3a8e5c:	e08f2002 	add	r2, pc, r2
  3a8e60:	e08f3003 	add	r3, pc, r3
  3a8e64:	ebff2145 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8e68:	e59d002c 	ldr	r0, [sp, #44]
  3a8e6c:	eaffff6f 	b	3a8c30 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x200>
  3a8e70:	e59f0128 	ldr	r0, [pc, #296]	; 3a8fa0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x570>
  3a8e74:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8e78:	e59f2124 	ldr	r2, [pc, #292]	; 3a8fa4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x574>
  3a8e7c:	e59f3124 	ldr	r3, [pc, #292]	; 3a8fa8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x578>
  3a8e80:	e08f0000 	add	r0, pc, r0
  3a8e84:	e08f2002 	add	r2, pc, r2
  3a8e88:	e08f3003 	add	r3, pc, r3
  3a8e8c:	ebff213b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8e90:	e5950004 	ldr	r0, [r5, #4]
  3a8e94:	eaffff3c 	b	3a8b8c <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x15c>
  3a8e98:	e59f010c 	ldr	r0, [pc, #268]	; 3a8fac <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x57c>
  3a8e9c:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8ea0:	e59f2108 	ldr	r2, [pc, #264]	; 3a8fb0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x580>
  3a8ea4:	e59f3108 	ldr	r3, [pc, #264]	; 3a8fb4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x584>
  3a8ea8:	e08f0000 	add	r0, pc, r0
  3a8eac:	e08f2002 	add	r2, pc, r2
  3a8eb0:	e08f3003 	add	r3, pc, r3
  3a8eb4:	ebff2131 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8eb8:	e59d004c 	ldr	r0, [sp, #76]
  3a8ebc:	eaffff3a 	b	3a8bac <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x17c>
  3a8ec0:	e59f00f0 	ldr	r0, [pc, #240]	; 3a8fb8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x588>
  3a8ec4:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8ec8:	e59f20ec 	ldr	r2, [pc, #236]	; 3a8fbc <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x58c>
  3a8ecc:	e59f30ec 	ldr	r3, [pc, #236]	; 3a8fc0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x590>
  3a8ed0:	e08f0000 	add	r0, pc, r0
  3a8ed4:	e08f2002 	add	r2, pc, r2
  3a8ed8:	e08f3003 	add	r3, pc, r3
  3a8edc:	ebff2127 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8ee0:	e59d0034 	ldr	r0, [sp, #52]
  3a8ee4:	eaffff1b 	b	3a8b58 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x128>
  3a8ee8:	e59f00d4 	ldr	r0, [pc, #212]	; 3a8fc4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x594>
  3a8eec:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8ef0:	e59f20d0 	ldr	r2, [pc, #208]	; 3a8fc8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x598>
  3a8ef4:	e59f30d0 	ldr	r3, [pc, #208]	; 3a8fcc <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x59c>
  3a8ef8:	e08f0000 	add	r0, pc, r0
  3a8efc:	e08f2002 	add	r2, pc, r2
  3a8f00:	e08f3003 	add	r3, pc, r3
  3a8f04:	ebff211d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8f08:	e59d504c 	ldr	r5, [sp, #76]
  3a8f0c:	eaffff1b 	b	3a8b80 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x150>
  3a8f10:	e59f00b8 	ldr	r0, [pc, #184]	; 3a8fd0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x5a0>
  3a8f14:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8f18:	e59f20b4 	ldr	r2, [pc, #180]	; 3a8fd4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x5a4>
  3a8f1c:	e59f30b4 	ldr	r3, [pc, #180]	; 3a8fd8 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x5a8>
  3a8f20:	e08f0000 	add	r0, pc, r0
  3a8f24:	e08f2002 	add	r2, pc, r2
  3a8f28:	e08f3003 	add	r3, pc, r3
  3a8f2c:	ebff2113 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8f30:	e59d504c 	ldr	r5, [sp, #76]
  3a8f34:	eaffff86 	b	3a8d54 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x324>
  3a8f38:	e59f009c 	ldr	r0, [pc, #156]	; 3a8fdc <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x5ac>
  3a8f3c:	e3a010a6 	mov	r1, #166	; 0xa6
  3a8f40:	e59f2098 	ldr	r2, [pc, #152]	; 3a8fe0 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x5b0>
  3a8f44:	e59f3098 	ldr	r3, [pc, #152]	; 3a8fe4 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x5b4>
  3a8f48:	e08f0000 	add	r0, pc, r0
  3a8f4c:	e08f2002 	add	r2, pc, r2
  3a8f50:	e08f3003 	add	r3, pc, r3
  3a8f54:	ebff2109 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8f58:	e59d0048 	ldr	r0, [sp, #72]
  3a8f5c:	eaffff7f 	b	3a8d60 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij+0x330>
  3a8f60:	00adfa80 	.word	0x00adfa80
  3a8f64:	00983d14 	.word	0x00983d14
  3a8f68:	00983d04 	.word	0x00983d04
  3a8f6c:	00a1c174 	.word	0x00a1c174
  3a8f70:	00980fec 	.word	0x00980fec
  3a8f74:	009867d0 	.word	0x009867d0
  3a8f78:	00981020 	.word	0x00981020
  3a8f7c:	00980fc4 	.word	0x00980fc4
  3a8f80:	00986754 	.word	0x00986754
  3a8f84:	00980ff4 	.word	0x00980ff4
  3a8f88:	00980f64 	.word	0x00980f64
  3a8f8c:	00986748 	.word	0x00986748
  3a8f90:	00980f98 	.word	0x00980f98
  3a8f94:	00980f3c 	.word	0x00980f3c
  3a8f98:	0098d01c 	.word	0x0098d01c
  3a8f9c:	00980f70 	.word	0x00980f70
  3a8fa0:	00980f14 	.word	0x00980f14
  3a8fa4:	009866f8 	.word	0x009866f8
  3a8fa8:	00980f48 	.word	0x00980f48
  3a8fac:	00980eec 	.word	0x00980eec
  3a8fb0:	0098667c 	.word	0x0098667c
  3a8fb4:	00980f20 	.word	0x00980f20
  3a8fb8:	00980ec4 	.word	0x00980ec4
  3a8fbc:	00986654 	.word	0x00986654
  3a8fc0:	00980ef8 	.word	0x00980ef8
  3a8fc4:	00980e9c 	.word	0x00980e9c
  3a8fc8:	0098662c 	.word	0x0098662c
  3a8fcc:	00980ed0 	.word	0x00980ed0
  3a8fd0:	00980e74 	.word	0x00980e74
  3a8fd4:	00986604 	.word	0x00986604
  3a8fd8:	00980ea8 	.word	0x00980ea8
  3a8fdc:	00980e4c 	.word	0x00980e4c
  3a8fe0:	00986630 	.word	0x00986630
  3a8fe4:	00980e80 	.word	0x00980e80
