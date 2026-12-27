/* _ZN7MenuMgr14InitPostEffectEv
 * MenuMgr::InitPostEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18096
 * Address: 0x005c4e20  Size: 0x658
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18096
 * Status: analysis listing
 */

005c4e20 <_ZN7MenuMgr14InitPostEffectEv>:
  5c4e20:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c4e24:	e24dd064 	sub	sp, sp, #100	; 0x64
  5c4e28:	e1a04000 	mov	r4, r0
  5c4e2c:	ebf731e5 	bl	3915c8 <_Z14GetVideoDriverv>
  5c4e30:	e59050b4 	ldr	r5, [r0, #180]
  5c4e34:	e5153004 	ldr	r3, [r5, #-4]
  5c4e38:	e3530000 	cmp	r3, #0	; 0x0
  5c4e3c:	0a000163 	beq	5c53d0 <_ZN7MenuMgr14InitPostEffectEv+0x5b0>
  5c4e40:	e593200c 	ldr	r2, [r3, #12]
  5c4e44:	e3a05001 	mov	r5, #1	; 0x1
  5c4e48:	e5933010 	ldr	r3, [r3, #16]
  5c4e4c:	e28d605c 	add	r6, sp, #92	; 0x5c
  5c4e50:	e58d5008 	str	r5, [sp, #8]
  5c4e54:	e1520003 	cmp	r2, r3
  5c4e58:	e58d5020 	str	r5, [sp, #32]
  5c4e5c:	d1a01003 	movle	r1, r3
  5c4e60:	c1a01002 	movgt	r1, r2
  5c4e64:	d1a03002 	movle	r3, r2
  5c4e68:	e58d1018 	str	r1, [sp, #24]
  5c4e6c:	e3a0200a 	mov	r2, #10	; 0xa
  5c4e70:	e58d301c 	str	r3, [sp, #28]
  5c4e74:	e58d200c 	str	r2, [sp, #12]
  5c4e78:	e3a03000 	mov	r3, #0	; 0x0
  5c4e7c:	e5cd5025 	strb	r5, [sp, #37]
  5c4e80:	e5cd3026 	strb	r3, [sp, #38]
  5c4e84:	e58d3010 	str	r3, [sp, #16]
  5c4e88:	e58d3014 	str	r3, [sp, #20]
  5c4e8c:	e5cd3024 	strb	r3, [sp, #36]
  5c4e90:	ebf731cc 	bl	3915c8 <_Z14GetVideoDriverv>
  5c4e94:	e59f2560 	ldr	r2, [pc, #1376]	; 5c53fc <_ZN7MenuMgr14InitPostEffectEv+0x5dc>
  5c4e98:	e28d3008 	add	r3, sp, #8	; 0x8
  5c4e9c:	e08f2002 	add	r2, pc, r2
  5c4ea0:	e59010c8 	ldr	r1, [r0, #200]
  5c4ea4:	e1a00006 	mov	r0, r6
  5c4ea8:	e58d5000 	str	r5, [sp]
  5c4eac:	eb0659f5 	bl	75b688 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  5c4eb0:	e59d005c 	ldr	r0, [sp, #92]
  5c4eb4:	e3500000 	cmp	r0, #0	; 0x0
  5c4eb8:	e58d003c 	str	r0, [sp, #60]
  5c4ebc:	01a02000 	moveq	r2, r0
  5c4ec0:	0a000003 	beq	5c4ed4 <_ZN7MenuMgr14InitPostEffectEv+0xb4>
  5c4ec4:	e2800004 	add	r0, r0, #4	; 0x4
  5c4ec8:	e1a01005 	mov	r1, r5
  5c4ecc:	ebf7075b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c4ed0:	e59d203c 	ldr	r2, [sp, #60]
  5c4ed4:	e5943090 	ldr	r3, [r4, #144]
  5c4ed8:	e28d0060 	add	r0, sp, #96	; 0x60
  5c4edc:	e5842090 	str	r2, [r4, #144]
  5c4ee0:	e5203024 	str	r3, [r0, #-36]!
  5c4ee4:	ebf8beb0 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5c4ee8:	e1a00006 	mov	r0, r6
  5c4eec:	ebf8beae 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5c4ef0:	e5940090 	ldr	r0, [r4, #144]
  5c4ef4:	e3500000 	cmp	r0, #0	; 0x0
  5c4ef8:	0a00012a 	beq	5c53a8 <_ZN7MenuMgr14InitPostEffectEv+0x588>
  5c4efc:	e3a01000 	mov	r1, #0	; 0x0
  5c4f00:	eb0666da 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  5c4f04:	e5940090 	ldr	r0, [r4, #144]
  5c4f08:	e3500000 	cmp	r0, #0	; 0x0
  5c4f0c:	0a0000c1 	beq	5c5218 <_ZN7MenuMgr14InitPostEffectEv+0x3f8>
  5c4f10:	e3a01000 	mov	r1, #0	; 0x0
  5c4f14:	e28d6028 	add	r6, sp, #40	; 0x28
  5c4f18:	eb0666e6 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  5c4f1c:	e59f14dc 	ldr	r1, [pc, #1244]	; 5c5400 <_ZN7MenuMgr14InitPostEffectEv+0x5e0>
  5c4f20:	e3a02000 	mov	r2, #0	; 0x0
  5c4f24:	e1a00006 	mov	r0, r6
  5c4f28:	e08f1001 	add	r1, pc, r1
  5c4f2c:	e28d5054 	add	r5, sp, #84	; 0x54
  5c4f30:	eb07b043 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  5c4f34:	e3a07000 	mov	r7, #0	; 0x0
  5c4f38:	ebf731a2 	bl	3915c8 <_Z14GetVideoDriverv>
  5c4f3c:	e59f34c0 	ldr	r3, [pc, #1216]	; 5c5404 <_ZN7MenuMgr14InitPostEffectEv+0x5e4>
  5c4f40:	e1a01006 	mov	r1, r6
  5c4f44:	e28dc058 	add	ip, sp, #88	; 0x58
  5c4f48:	e08f3003 	add	r3, pc, r3
  5c4f4c:	e58d7058 	str	r7, [sp, #88]
  5c4f50:	e58dc000 	str	ip, [sp]
  5c4f54:	e1a02000 	mov	r2, r0
  5c4f58:	e1a00005 	mov	r0, r5
  5c4f5c:	eb07b91f 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  5c4f60:	e1a02007 	mov	r2, r7
  5c4f64:	e1a03007 	mov	r3, r7
  5c4f68:	e1a01005 	mov	r1, r5
  5c4f6c:	e28d0050 	add	r0, sp, #80	; 0x50
  5c4f70:	eb0619e8 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  5c4f74:	e59d7050 	ldr	r7, [sp, #80]
  5c4f78:	e3570000 	cmp	r7, #0	; 0x0
  5c4f7c:	0a000002 	beq	5c4f8c <_ZN7MenuMgr14InitPostEffectEv+0x16c>
  5c4f80:	e1a00007 	mov	r0, r7
  5c4f84:	e3a01001 	mov	r1, #1	; 0x1
  5c4f88:	ebf7072c 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c4f8c:	e5945084 	ldr	r5, [r4, #132]
  5c4f90:	e5847084 	str	r7, [r4, #132]
  5c4f94:	e3550000 	cmp	r5, #0	; 0x0
  5c4f98:	0a00000b 	beq	5c4fcc <_ZN7MenuMgr14InitPostEffectEv+0x1ac>
  5c4f9c:	e5953000 	ldr	r3, [r5]
  5c4fa0:	e3530002 	cmp	r3, #2	; 0x2
  5c4fa4:	0a000098 	beq	5c520c <_ZN7MenuMgr14InitPostEffectEv+0x3ec>
  5c4fa8:	e1a00005 	mov	r0, r5
  5c4fac:	e3a01001 	mov	r1, #1	; 0x1
  5c4fb0:	ebf70730 	bl	386c78 <__aeabi_uwrite8+0x648>
  5c4fb4:	e3500000 	cmp	r0, #0	; 0x0
  5c4fb8:	1a000003 	bne	5c4fcc <_ZN7MenuMgr14InitPostEffectEv+0x1ac>
  5c4fbc:	e1a00005 	mov	r0, r5
  5c4fc0:	eb0618ff 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5c4fc4:	e1a00005 	mov	r0, r5
  5c4fc8:	ebf71da5 	bl	38c664 <_ZdlPv>
  5c4fcc:	e59d5050 	ldr	r5, [sp, #80]
  5c4fd0:	e3550000 	cmp	r5, #0	; 0x0
  5c4fd4:	0a00000b 	beq	5c5008 <_ZN7MenuMgr14InitPostEffectEv+0x1e8>
  5c4fd8:	e5953000 	ldr	r3, [r5]
  5c4fdc:	e3530002 	cmp	r3, #2	; 0x2
  5c4fe0:	0a000086 	beq	5c5200 <_ZN7MenuMgr14InitPostEffectEv+0x3e0>
  5c4fe4:	e1a00005 	mov	r0, r5
  5c4fe8:	e3a01001 	mov	r1, #1	; 0x1
  5c4fec:	ebf70721 	bl	386c78 <__aeabi_uwrite8+0x648>
  5c4ff0:	e3500000 	cmp	r0, #0	; 0x0
  5c4ff4:	1a000003 	bne	5c5008 <_ZN7MenuMgr14InitPostEffectEv+0x1e8>
  5c4ff8:	e1a00005 	mov	r0, r5
  5c4ffc:	eb0618f0 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5c5000:	e1a00005 	mov	r0, r5
  5c5004:	ebf71d96 	bl	38c664 <_ZdlPv>
  5c5008:	e59d5054 	ldr	r5, [sp, #84]
  5c500c:	e3550000 	cmp	r5, #0	; 0x0
  5c5010:	0a000004 	beq	5c5028 <_ZN7MenuMgr14InitPostEffectEv+0x208>
  5c5014:	e1a00005 	mov	r0, r5
  5c5018:	e3a01001 	mov	r1, #1	; 0x1
  5c501c:	ebf70715 	bl	386c78 <__aeabi_uwrite8+0x648>
  5c5020:	e3500000 	cmp	r0, #0	; 0x0
  5c5024:	0a000070 	beq	5c51ec <_ZN7MenuMgr14InitPostEffectEv+0x3cc>
  5c5028:	e59d3058 	ldr	r3, [sp, #88]
  5c502c:	e3530000 	cmp	r3, #0	; 0x0
  5c5030:	0a000003 	beq	5c5044 <_ZN7MenuMgr14InitPostEffectEv+0x224>
  5c5034:	e5932000 	ldr	r2, [r3]
  5c5038:	e512000c 	ldr	r0, [r2, #-12]
  5c503c:	e0830000 	add	r0, r3, r0
  5c5040:	ebf71165 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c5044:	ebf7315f 	bl	3915c8 <_Z14GetVideoDriverv>
  5c5048:	e28d504c 	add	r5, sp, #76	; 0x4c
  5c504c:	e3a02006 	mov	r2, #6	; 0x6
  5c5050:	e3a03000 	mov	r3, #0	; 0x0
  5c5054:	e59010c4 	ldr	r1, [r0, #196]
  5c5058:	e1a00005 	mov	r0, r5
  5c505c:	eb063b97 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  5c5060:	e59d004c 	ldr	r0, [sp, #76]
  5c5064:	e3500000 	cmp	r0, #0	; 0x0
  5c5068:	e58d0040 	str	r0, [sp, #64]
  5c506c:	01a02000 	moveq	r2, r0
  5c5070:	0a000002 	beq	5c5080 <_ZN7MenuMgr14InitPostEffectEv+0x260>
  5c5074:	e3a01001 	mov	r1, #1	; 0x1
  5c5078:	ebf706f0 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c507c:	e59d2040 	ldr	r2, [sp, #64]
  5c5080:	e5943088 	ldr	r3, [r4, #136]
  5c5084:	e28d0060 	add	r0, sp, #96	; 0x60
  5c5088:	e5842088 	str	r2, [r4, #136]
  5c508c:	e5203020 	str	r3, [r0, #-32]!
  5c5090:	ebf8be63 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  5c5094:	e1a00005 	mov	r0, r5
  5c5098:	ebf8be61 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  5c509c:	e5945084 	ldr	r5, [r4, #132]
  5c50a0:	e3550000 	cmp	r5, #0	; 0x0
  5c50a4:	0a000065 	beq	5c5240 <_ZN7MenuMgr14InitPostEffectEv+0x420>
  5c50a8:	e5950004 	ldr	r0, [r5, #4]
  5c50ac:	e3500000 	cmp	r0, #0	; 0x0
  5c50b0:	0a00006e 	beq	5c5270 <_ZN7MenuMgr14InitPostEffectEv+0x450>
  5c50b4:	e3a02000 	mov	r2, #0	; 0x0
  5c50b8:	e3a01002 	mov	r1, #2	; 0x2
  5c50bc:	e1a03002 	mov	r3, r2
  5c50c0:	eb062436 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  5c50c4:	e5945084 	ldr	r5, [r4, #132]
  5c50c8:	e3550000 	cmp	r5, #0	; 0x0
  5c50cc:	11a07005 	movne	r7, r5
  5c50d0:	e1c409b4 	strh	r0, [r4, #148]
  5c50d4:	0a000091 	beq	5c5320 <_ZN7MenuMgr14InitPostEffectEv+0x500>
  5c50d8:	e5950004 	ldr	r0, [r5, #4]
  5c50dc:	e3500000 	cmp	r0, #0	; 0x0
  5c50e0:	0a0000a6 	beq	5c5380 <_ZN7MenuMgr14InitPostEffectEv+0x560>
  5c50e4:	e59f131c 	ldr	r1, [pc, #796]	; 5c5408 <_ZN7MenuMgr14InitPostEffectEv+0x5e8>
  5c50e8:	e3a02000 	mov	r2, #0	; 0x0
  5c50ec:	e08f1001 	add	r1, pc, r1
  5c50f0:	eb062557 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  5c50f4:	e28d3060 	add	r3, sp, #96	; 0x60
  5c50f8:	eddf7abe 	flds	s15, [pc, #760]
  5c50fc:	e3a02000 	mov	r2, #0	; 0x0
  5c5100:	ee17ca90 	fmrs	ip, s15
  5c5104:	e523c018 	str	ip, [r3, #-24]!
  5c5108:	e1a01000 	mov	r1, r0
  5c510c:	e1a00007 	mov	r0, r7
  5c5110:	eb06f5ee 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5c5114:	ebf7312b 	bl	3915c8 <_Z14GetVideoDriverv>
  5c5118:	e3e02000 	mvn	r2, #0	; 0x0
  5c511c:	e1a03000 	mov	r3, r0
  5c5120:	e1a01000 	mov	r1, r0
  5c5124:	e28d0044 	add	r0, sp, #68	; 0x44
  5c5128:	e5933000 	ldr	r3, [r3]
  5c512c:	e1a0e00f 	mov	lr, pc
  5c5130:	e593f06c 	ldr	pc, [r3, #108]
  5c5134:	e59d5044 	ldr	r5, [sp, #68]
  5c5138:	e3550000 	cmp	r5, #0	; 0x0
  5c513c:	0a000002 	beq	5c514c <_ZN7MenuMgr14InitPostEffectEv+0x32c>
  5c5140:	e2850004 	add	r0, r5, #4	; 0x4
  5c5144:	e3a01001 	mov	r1, #1	; 0x1
  5c5148:	ebf706bc 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c514c:	e5940080 	ldr	r0, [r4, #128]
  5c5150:	e5845080 	str	r5, [r4, #128]
  5c5154:	e3500000 	cmp	r0, #0	; 0x0
  5c5158:	0a000000 	beq	5c5160 <_ZN7MenuMgr14InitPostEffectEv+0x340>
  5c515c:	ebf7111e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c5160:	e59d0044 	ldr	r0, [sp, #68]
  5c5164:	e3500000 	cmp	r0, #0	; 0x0
  5c5168:	0a000000 	beq	5c5170 <_ZN7MenuMgr14InitPostEffectEv+0x350>
  5c516c:	ebf7111a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c5170:	e5943080 	ldr	r3, [r4, #128]
  5c5174:	e3a0e000 	mov	lr, #0	; 0x0
  5c5178:	e2847090 	add	r7, r4, #144	; 0x90
  5c517c:	e1a0100e 	mov	r1, lr
  5c5180:	e1a00003 	mov	r0, r3
  5c5184:	e1a02007 	mov	r2, r7
  5c5188:	e593c000 	ldr	ip, [r3]
  5c518c:	e1a0300e 	mov	r3, lr
  5c5190:	e58de000 	str	lr, [sp]
  5c5194:	e1a0e00f 	mov	lr, pc
  5c5198:	e59cf024 	ldr	pc, [ip, #36]
  5c519c:	e5945088 	ldr	r5, [r4, #136]
  5c51a0:	e3550000 	cmp	r5, #0	; 0x0
  5c51a4:	11a08005 	movne	r8, r5
  5c51a8:	0a00003a 	beq	5c5298 <_ZN7MenuMgr14InitPostEffectEv+0x478>
  5c51ac:	e5950004 	ldr	r0, [r5, #4]
  5c51b0:	e3500000 	cmp	r0, #0	; 0x0
  5c51b4:	0a00004f 	beq	5c52f8 <_ZN7MenuMgr14InitPostEffectEv+0x4d8>
  5c51b8:	e3a02000 	mov	r2, #0	; 0x0
  5c51bc:	e3a01002 	mov	r1, #2	; 0x2
  5c51c0:	e1a03002 	mov	r3, r2
  5c51c4:	eb0623f5 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  5c51c8:	e1a03007 	mov	r3, r7
  5c51cc:	e3a02000 	mov	r2, #0	; 0x0
  5c51d0:	e1a01000 	mov	r1, r0
  5c51d4:	e1a00008 	mov	r0, r8
  5c51d8:	eb06f6a1 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5c51dc:	e1a00006 	mov	r0, r6
  5c51e0:	eb07b0dd 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  5c51e4:	e28dd064 	add	sp, sp, #100	; 0x64
  5c51e8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c51ec:	e1a00005 	mov	r0, r5
  5c51f0:	eb0622cc 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  5c51f4:	e1a00005 	mov	r0, r5
  5c51f8:	ebf71d19 	bl	38c664 <_ZdlPv>
  5c51fc:	eaffff89 	b	5c5028 <_ZN7MenuMgr14InitPostEffectEv+0x208>
  5c5200:	e1a00005 	mov	r0, r5
  5c5204:	eb061ef9 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5c5208:	eaffff75 	b	5c4fe4 <_ZN7MenuMgr14InitPostEffectEv+0x1c4>
  5c520c:	e1a00005 	mov	r0, r5
  5c5210:	eb061ef6 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5c5214:	eaffff63 	b	5c4fa8 <_ZN7MenuMgr14InitPostEffectEv+0x188>
  5c5218:	e59f01ec 	ldr	r0, [pc, #492]	; 5c540c <_ZN7MenuMgr14InitPostEffectEv+0x5ec>
  5c521c:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5220:	e59f21e8 	ldr	r2, [pc, #488]	; 5c5410 <_ZN7MenuMgr14InitPostEffectEv+0x5f0>
  5c5224:	e59f31e8 	ldr	r3, [pc, #488]	; 5c5414 <_ZN7MenuMgr14InitPostEffectEv+0x5f4>
  5c5228:	e08f0000 	add	r0, pc, r0
  5c522c:	e08f2002 	add	r2, pc, r2
  5c5230:	e08f3003 	add	r3, pc, r3
  5c5234:	ebf6b051 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5238:	e5940090 	ldr	r0, [r4, #144]
  5c523c:	eaffff33 	b	5c4f10 <_ZN7MenuMgr14InitPostEffectEv+0xf0>
  5c5240:	e59f01d0 	ldr	r0, [pc, #464]	; 5c5418 <_ZN7MenuMgr14InitPostEffectEv+0x5f8>
  5c5244:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5248:	e59f21cc 	ldr	r2, [pc, #460]	; 5c541c <_ZN7MenuMgr14InitPostEffectEv+0x5fc>
  5c524c:	e59f31cc 	ldr	r3, [pc, #460]	; 5c5420 <_ZN7MenuMgr14InitPostEffectEv+0x600>
  5c5250:	e08f0000 	add	r0, pc, r0
  5c5254:	e08f2002 	add	r2, pc, r2
  5c5258:	e08f3003 	add	r3, pc, r3
  5c525c:	ebf6b047 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5260:	e5945084 	ldr	r5, [r4, #132]
  5c5264:	e5950004 	ldr	r0, [r5, #4]
  5c5268:	e3500000 	cmp	r0, #0	; 0x0
  5c526c:	1affff90 	bne	5c50b4 <_ZN7MenuMgr14InitPostEffectEv+0x294>
  5c5270:	e59f01ac 	ldr	r0, [pc, #428]	; 5c5424 <_ZN7MenuMgr14InitPostEffectEv+0x604>
  5c5274:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5278:	e59f21a8 	ldr	r2, [pc, #424]	; 5c5428 <_ZN7MenuMgr14InitPostEffectEv+0x608>
  5c527c:	e59f31a8 	ldr	r3, [pc, #424]	; 5c542c <_ZN7MenuMgr14InitPostEffectEv+0x60c>
  5c5280:	e08f0000 	add	r0, pc, r0
  5c5284:	e08f2002 	add	r2, pc, r2
  5c5288:	e08f3003 	add	r3, pc, r3
  5c528c:	ebf6b03b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5290:	e5950004 	ldr	r0, [r5, #4]
  5c5294:	eaffff86 	b	5c50b4 <_ZN7MenuMgr14InitPostEffectEv+0x294>
  5c5298:	e59fa190 	ldr	sl, [pc, #400]	; 5c5430 <_ZN7MenuMgr14InitPostEffectEv+0x610>
  5c529c:	e3a010a6 	mov	r1, #166	; 0xa6
  5c52a0:	e59f918c 	ldr	r9, [pc, #396]	; 5c5434 <_ZN7MenuMgr14InitPostEffectEv+0x614>
  5c52a4:	e59fb18c 	ldr	fp, [pc, #396]	; 5c5438 <_ZN7MenuMgr14InitPostEffectEv+0x618>
  5c52a8:	e08fa00a 	add	sl, pc, sl
  5c52ac:	e08f9009 	add	r9, pc, r9
  5c52b0:	e1a0000a 	mov	r0, sl
  5c52b4:	e08fb00b 	add	fp, pc, fp
  5c52b8:	e1a02009 	mov	r2, r9
  5c52bc:	e1a0300b 	mov	r3, fp
  5c52c0:	ebf6b02e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c52c4:	e5945088 	ldr	r5, [r4, #136]
  5c52c8:	e3550000 	cmp	r5, #0	; 0x0
  5c52cc:	e1a08005 	mov	r8, r5
  5c52d0:	1affffb5 	bne	5c51ac <_ZN7MenuMgr14InitPostEffectEv+0x38c>
  5c52d4:	e1a0000a 	mov	r0, sl
  5c52d8:	e1a02009 	mov	r2, r9
  5c52dc:	e1a0300b 	mov	r3, fp
  5c52e0:	e3a010a6 	mov	r1, #166	; 0xa6
  5c52e4:	ebf6b025 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c52e8:	e5945088 	ldr	r5, [r4, #136]
  5c52ec:	e5950004 	ldr	r0, [r5, #4]
  5c52f0:	e3500000 	cmp	r0, #0	; 0x0
  5c52f4:	1affffaf 	bne	5c51b8 <_ZN7MenuMgr14InitPostEffectEv+0x398>
  5c52f8:	e59f013c 	ldr	r0, [pc, #316]	; 5c543c <_ZN7MenuMgr14InitPostEffectEv+0x61c>
  5c52fc:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5300:	e59f2138 	ldr	r2, [pc, #312]	; 5c5440 <_ZN7MenuMgr14InitPostEffectEv+0x620>
  5c5304:	e59f3138 	ldr	r3, [pc, #312]	; 5c5444 <_ZN7MenuMgr14InitPostEffectEv+0x624>
  5c5308:	e08f0000 	add	r0, pc, r0
  5c530c:	e08f2002 	add	r2, pc, r2
  5c5310:	e08f3003 	add	r3, pc, r3
  5c5314:	ebf6b019 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5318:	e5950004 	ldr	r0, [r5, #4]
  5c531c:	eaffffa5 	b	5c51b8 <_ZN7MenuMgr14InitPostEffectEv+0x398>
  5c5320:	e59f8120 	ldr	r8, [pc, #288]	; 5c5448 <_ZN7MenuMgr14InitPostEffectEv+0x628>
  5c5324:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5328:	e59fa11c 	ldr	sl, [pc, #284]	; 5c544c <_ZN7MenuMgr14InitPostEffectEv+0x62c>
  5c532c:	e59f911c 	ldr	r9, [pc, #284]	; 5c5450 <_ZN7MenuMgr14InitPostEffectEv+0x630>
  5c5330:	e08f8008 	add	r8, pc, r8
  5c5334:	e08fa00a 	add	sl, pc, sl
  5c5338:	e1a00008 	mov	r0, r8
  5c533c:	e08f9009 	add	r9, pc, r9
  5c5340:	e1a0200a 	mov	r2, sl
  5c5344:	e1a03009 	mov	r3, r9
  5c5348:	ebf6b00c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c534c:	e5945084 	ldr	r5, [r4, #132]
  5c5350:	e3550000 	cmp	r5, #0	; 0x0
  5c5354:	e1a07005 	mov	r7, r5
  5c5358:	1affff5e 	bne	5c50d8 <_ZN7MenuMgr14InitPostEffectEv+0x2b8>
  5c535c:	e1a00008 	mov	r0, r8
  5c5360:	e1a0200a 	mov	r2, sl
  5c5364:	e1a03009 	mov	r3, r9
  5c5368:	e3a010a6 	mov	r1, #166	; 0xa6
  5c536c:	ebf6b003 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c5370:	e5945084 	ldr	r5, [r4, #132]
  5c5374:	e5950004 	ldr	r0, [r5, #4]
  5c5378:	e3500000 	cmp	r0, #0	; 0x0
  5c537c:	1affff58 	bne	5c50e4 <_ZN7MenuMgr14InitPostEffectEv+0x2c4>
  5c5380:	e59f00cc 	ldr	r0, [pc, #204]	; 5c5454 <_ZN7MenuMgr14InitPostEffectEv+0x634>
  5c5384:	e3a010a6 	mov	r1, #166	; 0xa6
  5c5388:	e59f20c8 	ldr	r2, [pc, #200]	; 5c5458 <_ZN7MenuMgr14InitPostEffectEv+0x638>
  5c538c:	e59f30c8 	ldr	r3, [pc, #200]	; 5c545c <_ZN7MenuMgr14InitPostEffectEv+0x63c>
  5c5390:	e08f0000 	add	r0, pc, r0
  5c5394:	e08f2002 	add	r2, pc, r2
  5c5398:	e08f3003 	add	r3, pc, r3
  5c539c:	ebf6aff7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c53a0:	e5950004 	ldr	r0, [r5, #4]
  5c53a4:	eaffff4e 	b	5c50e4 <_ZN7MenuMgr14InitPostEffectEv+0x2c4>
  5c53a8:	e59f00b0 	ldr	r0, [pc, #176]	; 5c5460 <_ZN7MenuMgr14InitPostEffectEv+0x640>
  5c53ac:	e3a010a6 	mov	r1, #166	; 0xa6
  5c53b0:	e59f20ac 	ldr	r2, [pc, #172]	; 5c5464 <_ZN7MenuMgr14InitPostEffectEv+0x644>
  5c53b4:	e59f30ac 	ldr	r3, [pc, #172]	; 5c5468 <_ZN7MenuMgr14InitPostEffectEv+0x648>
  5c53b8:	e08f0000 	add	r0, pc, r0
  5c53bc:	e08f2002 	add	r2, pc, r2
  5c53c0:	e08f3003 	add	r3, pc, r3
  5c53c4:	ebf6afed 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c53c8:	e5940090 	ldr	r0, [r4, #144]
  5c53cc:	eafffeca 	b	5c4efc <_ZN7MenuMgr14InitPostEffectEv+0xdc>
  5c53d0:	e59f0094 	ldr	r0, [pc, #148]	; 5c546c <_ZN7MenuMgr14InitPostEffectEv+0x64c>
  5c53d4:	e3a010a6 	mov	r1, #166	; 0xa6
  5c53d8:	e59f2090 	ldr	r2, [pc, #144]	; 5c5470 <_ZN7MenuMgr14InitPostEffectEv+0x650>
  5c53dc:	e59f3090 	ldr	r3, [pc, #144]	; 5c5474 <_ZN7MenuMgr14InitPostEffectEv+0x654>
  5c53e0:	e08f0000 	add	r0, pc, r0
  5c53e4:	e08f2002 	add	r2, pc, r2
  5c53e8:	e08f3003 	add	r3, pc, r3
  5c53ec:	ebf6afe3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c53f0:	e5153004 	ldr	r3, [r5, #-4]
  5c53f4:	eafffe91 	b	5c4e40 <_ZN7MenuMgr14InitPostEffectEv+0x20>
  5c53f8:	3b400000 	.word	0x3b400000
  5c53fc:	0078ce90 	.word	0x0078ce90
  5c5400:	0077f158 	.word	0x0077f158
  5c5404:	0077f14c 	.word	0x0077f14c
  5c5408:	0077efb0 	.word	0x0077efb0
  5c540c:	00764b6c 	.word	0x00764b6c
  5c5410:	0078cd18 	.word	0x0078cd18
  5c5414:	00764ba0 	.word	0x00764ba0
  5c5418:	00764b44 	.word	0x00764b44
  5c541c:	0078cbe8 	.word	0x0078cbe8
  5c5420:	00764b78 	.word	0x00764b78
  5c5424:	00764b14 	.word	0x00764b14
  5c5428:	0078cc0c 	.word	0x0078cc0c
  5c542c:	00764b48 	.word	0x00764b48
  5c5430:	00764aec 	.word	0x00764aec
  5c5434:	0078cb90 	.word	0x0078cb90
  5c5438:	00764b1c 	.word	0x00764b1c
  5c543c:	00764a8c 	.word	0x00764a8c
  5c5440:	0078cb84 	.word	0x0078cb84
  5c5444:	00764ac0 	.word	0x00764ac0
  5c5448:	00764a64 	.word	0x00764a64
  5c544c:	0078cb08 	.word	0x0078cb08
  5c5450:	00764a94 	.word	0x00764a94
  5c5454:	00764a04 	.word	0x00764a04
  5c5458:	0078cafc 	.word	0x0078cafc
  5c545c:	00764a38 	.word	0x00764a38
  5c5460:	007649dc 	.word	0x007649dc
  5c5464:	0078cb88 	.word	0x0078cb88
  5c5468:	00764a10 	.word	0x00764a10
  5c546c:	007649b4 	.word	0x007649b4
  5c5470:	0078cb08 	.word	0x0078cb08
  5c5474:	007649e8 	.word	0x007649e8
