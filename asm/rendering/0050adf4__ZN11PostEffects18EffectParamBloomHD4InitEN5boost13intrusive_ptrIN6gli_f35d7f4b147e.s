/* _ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * PostEffects::EffectParamBloomHD::Init(boost::intrusive_ptr<glitch::video::CMaterial>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21532
 * Address: 0x0050adf4  Size: 0xb64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 21532
 * Status: analysis listing
 */

0050adf4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  50adf4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50adf8:	e5913000 	ldr	r3, [r1]
  50adfc:	e24dd074 	sub	sp, sp, #116	; 0x74
  50ae00:	e59f5728 	ldr	r5, [pc, #1832]	; 50b530 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x73c>
  50ae04:	e3530000 	cmp	r3, #0	; 0x0
  50ae08:	e1a04000 	mov	r4, r0
  50ae0c:	e58d306c 	str	r3, [sp, #108]
  50ae10:	e08f5005 	add	r5, pc, r5
  50ae14:	0a000002 	beq	50ae24 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x30>
  50ae18:	e1a00003 	mov	r0, r3
  50ae1c:	e3a01001 	mov	r1, #1	; 0x1
  50ae20:	ebf9ef86 	bl	386c40 <__aeabi_uwrite8+0x610>
  50ae24:	e1a00004 	mov	r0, r4
  50ae28:	e28d106c 	add	r1, sp, #108	; 0x6c
  50ae2c:	ebfffe7c 	bl	50a824 <_ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>
  50ae30:	e59d606c 	ldr	r6, [sp, #108]
  50ae34:	e3560000 	cmp	r6, #0	; 0x0
  50ae38:	0a00000b 	beq	50ae6c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x78>
  50ae3c:	e5963000 	ldr	r3, [r6]
  50ae40:	e3530002 	cmp	r3, #2	; 0x2
  50ae44:	0a000154 	beq	50b39c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5a8>
  50ae48:	e1a00006 	mov	r0, r6
  50ae4c:	e3a01001 	mov	r1, #1	; 0x1
  50ae50:	ebf9ef88 	bl	386c78 <__aeabi_uwrite8+0x648>
  50ae54:	e3500000 	cmp	r0, #0	; 0x0
  50ae58:	1a000003 	bne	50ae6c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x78>
  50ae5c:	e1a00006 	mov	r0, r6
  50ae60:	eb090157 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50ae64:	e1a00006 	mov	r0, r6
  50ae68:	ebfa05fd 	bl	38c664 <_ZdlPv>
  50ae6c:	ebfa19d5 	bl	3915c8 <_Z14GetVideoDriverv>
  50ae70:	e59060b4 	ldr	r6, [r0, #180]
  50ae74:	e5163004 	ldr	r3, [r6, #-4]
  50ae78:	e3530000 	cmp	r3, #0	; 0x0
  50ae7c:	0a0002ab 	beq	50b930 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xb3c>
  50ae80:	e593100c 	ldr	r1, [r3, #12]
  50ae84:	e3a06001 	mov	r6, #1	; 0x1
  50ae88:	e5932010 	ldr	r2, [r3, #16]
  50ae8c:	e3a03000 	mov	r3, #0	; 0x0
  50ae90:	e58d6014 	str	r6, [sp, #20]
  50ae94:	e28d7068 	add	r7, sp, #104	; 0x68
  50ae98:	e5cd3032 	strb	r3, [sp, #50]
  50ae9c:	e58d1024 	str	r1, [sp, #36]
  50aea0:	e3a0100a 	mov	r1, #10	; 0xa
  50aea4:	e58d2028 	str	r2, [sp, #40]
  50aea8:	e58d1018 	str	r1, [sp, #24]
  50aeac:	e58d301c 	str	r3, [sp, #28]
  50aeb0:	e58d3020 	str	r3, [sp, #32]
  50aeb4:	e5cd3030 	strb	r3, [sp, #48]
  50aeb8:	e58d602c 	str	r6, [sp, #44]
  50aebc:	e5cd6031 	strb	r6, [sp, #49]
  50aec0:	ebfa19c0 	bl	3915c8 <_Z14GetVideoDriverv>
  50aec4:	e59f2668 	ldr	r2, [pc, #1640]	; 50b534 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x740>
  50aec8:	e28d3014 	add	r3, sp, #20	; 0x14
  50aecc:	e08f2002 	add	r2, pc, r2
  50aed0:	e59010c8 	ldr	r1, [r0, #200]
  50aed4:	e1a00007 	mov	r0, r7
  50aed8:	e58d6000 	str	r6, [sp]
  50aedc:	eb0941e9 	bl	75b688 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  50aee0:	e59d0068 	ldr	r0, [sp, #104]
  50aee4:	e3500000 	cmp	r0, #0	; 0x0
  50aee8:	e58d0050 	str	r0, [sp, #80]
  50aeec:	01a02000 	moveq	r2, r0
  50aef0:	0a000003 	beq	50af04 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x110>
  50aef4:	e2800004 	add	r0, r0, #4	; 0x4
  50aef8:	e1a01006 	mov	r1, r6
  50aefc:	ebf9ef4f 	bl	386c40 <__aeabi_uwrite8+0x610>
  50af00:	e59d2050 	ldr	r2, [sp, #80]
  50af04:	e5943038 	ldr	r3, [r4, #56]
  50af08:	e28d0070 	add	r0, sp, #112	; 0x70
  50af0c:	e5842038 	str	r2, [r4, #56]
  50af10:	e5203020 	str	r3, [r0, #-32]!
  50af14:	ebfba6a4 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  50af18:	e1a00007 	mov	r0, r7
  50af1c:	ebfba6a2 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  50af20:	e5940038 	ldr	r0, [r4, #56]
  50af24:	e3500000 	cmp	r0, #0	; 0x0
  50af28:	0a00014e 	beq	50b468 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x674>
  50af2c:	e3a01000 	mov	r1, #0	; 0x0
  50af30:	eb094ece 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50af34:	e5940038 	ldr	r0, [r4, #56]
  50af38:	e3500000 	cmp	r0, #0	; 0x0
  50af3c:	0a000157 	beq	50b4a0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x6ac>
  50af40:	e3a01000 	mov	r1, #0	; 0x0
  50af44:	e28d6034 	add	r6, sp, #52	; 0x34
  50af48:	eb094eda 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50af4c:	e59f15e4 	ldr	r1, [pc, #1508]	; 50b538 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x744>
  50af50:	e3a02000 	mov	r2, #0	; 0x0
  50af54:	e1a00006 	mov	r0, r6
  50af58:	e08f1001 	add	r1, pc, r1
  50af5c:	e28d8060 	add	r8, sp, #96	; 0x60
  50af60:	eb0a9837 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  50af64:	e3a07000 	mov	r7, #0	; 0x0
  50af68:	ebfa1996 	bl	3915c8 <_Z14GetVideoDriverv>
  50af6c:	e59f35c8 	ldr	r3, [pc, #1480]	; 50b53c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x748>
  50af70:	e1a01006 	mov	r1, r6
  50af74:	e28dc064 	add	ip, sp, #100	; 0x64
  50af78:	e08f3003 	add	r3, pc, r3
  50af7c:	e58dc000 	str	ip, [sp]
  50af80:	e58d7064 	str	r7, [sp, #100]
  50af84:	e1a02000 	mov	r2, r0
  50af88:	e1a00008 	mov	r0, r8
  50af8c:	eb0aa113 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  50af90:	e1a01008 	mov	r1, r8
  50af94:	e1a02007 	mov	r2, r7
  50af98:	e28d005c 	add	r0, sp, #92	; 0x5c
  50af9c:	e1a03007 	mov	r3, r7
  50afa0:	eb0901dc 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  50afa4:	e59d805c 	ldr	r8, [sp, #92]
  50afa8:	e1580007 	cmp	r8, r7
  50afac:	0a000002 	beq	50afbc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1c8>
  50afb0:	e1a00008 	mov	r0, r8
  50afb4:	e3a01001 	mov	r1, #1	; 0x1
  50afb8:	ebf9ef20 	bl	386c40 <__aeabi_uwrite8+0x610>
  50afbc:	e594703c 	ldr	r7, [r4, #60]
  50afc0:	e584803c 	str	r8, [r4, #60]
  50afc4:	e3570000 	cmp	r7, #0	; 0x0
  50afc8:	0a00000b 	beq	50affc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x208>
  50afcc:	e5973000 	ldr	r3, [r7]
  50afd0:	e3530002 	cmp	r3, #2	; 0x2
  50afd4:	0a0000f3 	beq	50b3a8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5b4>
  50afd8:	e1a00007 	mov	r0, r7
  50afdc:	e3a01001 	mov	r1, #1	; 0x1
  50afe0:	ebf9ef24 	bl	386c78 <__aeabi_uwrite8+0x648>
  50afe4:	e3500000 	cmp	r0, #0	; 0x0
  50afe8:	1a000003 	bne	50affc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x208>
  50afec:	e1a00007 	mov	r0, r7
  50aff0:	eb0900f3 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50aff4:	e1a00007 	mov	r0, r7
  50aff8:	ebfa0599 	bl	38c664 <_ZdlPv>
  50affc:	e59d705c 	ldr	r7, [sp, #92]
  50b000:	e3570000 	cmp	r7, #0	; 0x0
  50b004:	0a00000b 	beq	50b038 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x244>
  50b008:	e5973000 	ldr	r3, [r7]
  50b00c:	e3530002 	cmp	r3, #2	; 0x2
  50b010:	0a0000e7 	beq	50b3b4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5c0>
  50b014:	e1a00007 	mov	r0, r7
  50b018:	e3a01001 	mov	r1, #1	; 0x1
  50b01c:	ebf9ef15 	bl	386c78 <__aeabi_uwrite8+0x648>
  50b020:	e3500000 	cmp	r0, #0	; 0x0
  50b024:	1a000003 	bne	50b038 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x244>
  50b028:	e1a00007 	mov	r0, r7
  50b02c:	eb0900e4 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50b030:	e1a00007 	mov	r0, r7
  50b034:	ebfa058a 	bl	38c664 <_ZdlPv>
  50b038:	e59d7060 	ldr	r7, [sp, #96]
  50b03c:	e3570000 	cmp	r7, #0	; 0x0
  50b040:	0a000004 	beq	50b058 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x264>
  50b044:	e1a00007 	mov	r0, r7
  50b048:	e3a01001 	mov	r1, #1	; 0x1
  50b04c:	ebf9ef09 	bl	386c78 <__aeabi_uwrite8+0x648>
  50b050:	e3500000 	cmp	r0, #0	; 0x0
  50b054:	0a0000cb 	beq	50b388 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x594>
  50b058:	e59d3064 	ldr	r3, [sp, #100]
  50b05c:	e3530000 	cmp	r3, #0	; 0x0
  50b060:	0a000003 	beq	50b074 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x280>
  50b064:	e5932000 	ldr	r2, [r3]
  50b068:	e512000c 	ldr	r0, [r2, #-12]
  50b06c:	e0830000 	add	r0, r3, r0
  50b070:	ebf9f959 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50b074:	e594703c 	ldr	r7, [r4, #60]
  50b078:	e3570000 	cmp	r7, #0	; 0x0
  50b07c:	0a000111 	beq	50b4c8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x6d4>
  50b080:	e5970004 	ldr	r0, [r7, #4]
  50b084:	e3500000 	cmp	r0, #0	; 0x0
  50b088:	0a00011a 	beq	50b4f8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x704>
  50b08c:	e3a02000 	mov	r2, #0	; 0x0
  50b090:	e3a01002 	mov	r1, #2	; 0x2
  50b094:	e1a03002 	mov	r3, r2
  50b098:	eb090c40 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  50b09c:	e1a01000 	mov	r1, r0
  50b0a0:	e594003c 	ldr	r0, [r4, #60]
  50b0a4:	e1c415b4 	strh	r1, [r4, #84]
  50b0a8:	e3500000 	cmp	r0, #0	; 0x0
  50b0ac:	0a00016e 	beq	50b66c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x878>
  50b0b0:	e59fa514 	ldr	sl, [pc, #1300]	; 50b5cc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7d8>
  50b0b4:	e3a02000 	mov	r2, #0	; 0x0
  50b0b8:	e795300a 	ldr	r3, [r5, sl]
  50b0bc:	eb09dee8 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50b0c0:	e594703c 	ldr	r7, [r4, #60]
  50b0c4:	e3570000 	cmp	r7, #0	; 0x0
  50b0c8:	11a08007 	movne	r8, r7
  50b0cc:	0a000178 	beq	50b6b4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x8c0>
  50b0d0:	e5970004 	ldr	r0, [r7, #4]
  50b0d4:	e3500000 	cmp	r0, #0	; 0x0
  50b0d8:	0a00018f 	beq	50b71c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x928>
  50b0dc:	e59f145c 	ldr	r1, [pc, #1116]	; 50b540 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x74c>
  50b0e0:	e3a02000 	mov	r2, #0	; 0x0
  50b0e4:	e08f1001 	add	r1, pc, r1
  50b0e8:	eb090d59 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b0ec:	eef07a00 	fconsts	s15, #0
  50b0f0:	e28d3070 	add	r3, sp, #112	; 0x70
  50b0f4:	e3a02000 	mov	r2, #0	; 0x0
  50b0f8:	ee17ca90 	fmrs	ip, s15
  50b0fc:	e523c018 	str	ip, [r3, #-24]!
  50b100:	e1a01000 	mov	r1, r0
  50b104:	e1a00008 	mov	r0, r8
  50b108:	eb09ddf0 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  50b10c:	e594703c 	ldr	r7, [r4, #60]
  50b110:	e3570000 	cmp	r7, #0	; 0x0
  50b114:	11a08007 	movne	r8, r7
  50b118:	0a000189 	beq	50b744 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x950>
  50b11c:	e5980004 	ldr	r0, [r8, #4]
  50b120:	e3500000 	cmp	r0, #0	; 0x0
  50b124:	0a00019f 	beq	50b7a8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x9b4>
  50b128:	e59f1414 	ldr	r1, [pc, #1044]	; 50b544 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x750>
  50b12c:	e08f1001 	add	r1, pc, r1
  50b130:	eb090be5 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  50b134:	e5c70008 	strb	r0, [r7, #8]
  50b138:	ebfa1922 	bl	3915c8 <_Z14GetVideoDriverv>
  50b13c:	e3e02000 	mvn	r2, #0	; 0x0
  50b140:	e1a03000 	mov	r3, r0
  50b144:	e1a01000 	mov	r1, r0
  50b148:	e28d0054 	add	r0, sp, #84	; 0x54
  50b14c:	e5933000 	ldr	r3, [r3]
  50b150:	e1a0e00f 	mov	lr, pc
  50b154:	e593f06c 	ldr	pc, [r3, #108]
  50b158:	e59d7054 	ldr	r7, [sp, #84]
  50b15c:	e3570000 	cmp	r7, #0	; 0x0
  50b160:	0a000002 	beq	50b170 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x37c>
  50b164:	e2870004 	add	r0, r7, #4	; 0x4
  50b168:	e3a01001 	mov	r1, #1	; 0x1
  50b16c:	ebf9eeb3 	bl	386c40 <__aeabi_uwrite8+0x610>
  50b170:	e5940044 	ldr	r0, [r4, #68]
  50b174:	e5847044 	str	r7, [r4, #68]
  50b178:	e3500000 	cmp	r0, #0	; 0x0
  50b17c:	0a000000 	beq	50b184 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x390>
  50b180:	ebf9f915 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50b184:	e59d0054 	ldr	r0, [sp, #84]
  50b188:	e3500000 	cmp	r0, #0	; 0x0
  50b18c:	0a000000 	beq	50b194 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3a0>
  50b190:	ebf9f911 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50b194:	e594c044 	ldr	ip, [r4, #68]
  50b198:	e3a0e000 	mov	lr, #0	; 0x0
  50b19c:	e1a0100e 	mov	r1, lr
  50b1a0:	e2842038 	add	r2, r4, #56	; 0x38
  50b1a4:	e1a0000c 	mov	r0, ip
  50b1a8:	e1a0300e 	mov	r3, lr
  50b1ac:	e59cc000 	ldr	ip, [ip]
  50b1b0:	e58de000 	str	lr, [sp]
  50b1b4:	e1a0e00f 	mov	lr, pc
  50b1b8:	e59cf024 	ldr	pc, [ip, #36]
  50b1bc:	e5947004 	ldr	r7, [r4, #4]
  50b1c0:	e3570000 	cmp	r7, #0	; 0x0
  50b1c4:	0a000181 	beq	50b7d0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x9dc>
  50b1c8:	e5970004 	ldr	r0, [r7, #4]
  50b1cc:	e3500000 	cmp	r0, #0	; 0x0
  50b1d0:	0a00018a 	beq	50b800 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xa0c>
  50b1d4:	e59f136c 	ldr	r1, [pc, #876]	; 50b548 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x754>
  50b1d8:	e3a02000 	mov	r2, #0	; 0x0
  50b1dc:	e08f1001 	add	r1, pc, r1
  50b1e0:	eb090d1b 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b1e4:	e5947004 	ldr	r7, [r4, #4]
  50b1e8:	eddf7acc 	flds	s15, [pc, #816]
  50b1ec:	edc47a06 	fsts	s15, [r4, #24]
  50b1f0:	e3570000 	cmp	r7, #0	; 0x0
  50b1f4:	edc47a04 	fsts	s15, [r4, #16]
  50b1f8:	edc47a05 	fsts	s15, [r4, #20]
  50b1fc:	e1c404ba 	strh	r0, [r4, #74]
  50b200:	0a000188 	beq	50b828 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xa34>
  50b204:	e5970004 	ldr	r0, [r7, #4]
  50b208:	e3500000 	cmp	r0, #0	; 0x0
  50b20c:	0a000191 	beq	50b858 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xa64>
  50b210:	e59f1334 	ldr	r1, [pc, #820]	; 50b54c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x758>
  50b214:	e3a02000 	mov	r2, #0	; 0x0
  50b218:	e08f1001 	add	r1, pc, r1
  50b21c:	eb090d0c 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b220:	eddf7abf 	flds	s15, [pc, #764]
  50b224:	edc47a07 	fsts	s15, [r4, #28]
  50b228:	eddf7abe 	flds	s15, [pc, #760]
  50b22c:	edc47a08 	fsts	s15, [r4, #32]
  50b230:	eef67a00 	fconsts	s15, #96
  50b234:	e5947004 	ldr	r7, [r4, #4]
  50b238:	e3570000 	cmp	r7, #0	; 0x0
  50b23c:	edc47a09 	fsts	s15, [r4, #36]
  50b240:	e1c404bc 	strh	r0, [r4, #76]
  50b244:	0a00018d 	beq	50b880 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xa8c>
  50b248:	e5970004 	ldr	r0, [r7, #4]
  50b24c:	e3500000 	cmp	r0, #0	; 0x0
  50b250:	0a000196 	beq	50b8b0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xabc>
  50b254:	e59f12f4 	ldr	r1, [pc, #756]	; 50b550 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x75c>
  50b258:	e3a02000 	mov	r2, #0	; 0x0
  50b25c:	e08f1001 	add	r1, pc, r1
  50b260:	eb090cfb 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b264:	e5947004 	ldr	r7, [r4, #4]
  50b268:	eddf7aaf 	flds	s15, [pc, #700]
  50b26c:	edc47a0c 	fsts	s15, [r4, #48]
  50b270:	e3570000 	cmp	r7, #0	; 0x0
  50b274:	edc47a0a 	fsts	s15, [r4, #40]
  50b278:	edc47a0b 	fsts	s15, [r4, #44]
  50b27c:	e1c404be 	strh	r0, [r4, #78]
  50b280:	0a000194 	beq	50b8d8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xae4>
  50b284:	e5970004 	ldr	r0, [r7, #4]
  50b288:	e3500000 	cmp	r0, #0	; 0x0
  50b28c:	0a00019d 	beq	50b908 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xb14>
  50b290:	e59f12bc 	ldr	r1, [pc, #700]	; 50b554 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x760>
  50b294:	e3a02000 	mov	r2, #0	; 0x0
  50b298:	e08f1001 	add	r1, pc, r1
  50b29c:	eb090cec 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b2a0:	eef07a00 	fconsts	s15, #0
  50b2a4:	e5947004 	ldr	r7, [r4, #4]
  50b2a8:	e3570000 	cmp	r7, #0	; 0x0
  50b2ac:	edc47a03 	fsts	s15, [r4, #12]
  50b2b0:	e1c404b8 	strh	r0, [r4, #72]
  50b2b4:	0a000061 	beq	50b440 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x64c>
  50b2b8:	e5970004 	ldr	r0, [r7, #4]
  50b2bc:	e3500000 	cmp	r0, #0	; 0x0
  50b2c0:	0a00003e 	beq	50b3c0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5cc>
  50b2c4:	e59f128c 	ldr	r1, [pc, #652]	; 50b558 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x764>
  50b2c8:	e3a02000 	mov	r2, #0	; 0x0
  50b2cc:	e08f1001 	add	r1, pc, r1
  50b2d0:	eb090cdf 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b2d4:	e795300a 	ldr	r3, [r5, sl]
  50b2d8:	e1c405b0 	strh	r0, [r4, #80]
  50b2dc:	e5930000 	ldr	r0, [r3]
  50b2e0:	e3500000 	cmp	r0, #0	; 0x0
  50b2e4:	e58d004c 	str	r0, [sp, #76]
  50b2e8:	01a02000 	moveq	r2, r0
  50b2ec:	0a000003 	beq	50b300 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x50c>
  50b2f0:	e2800004 	add	r0, r0, #4	; 0x4
  50b2f4:	e3a01001 	mov	r1, #1	; 0x1
  50b2f8:	ebf9ee50 	bl	386c40 <__aeabi_uwrite8+0x610>
  50b2fc:	e59d204c 	ldr	r2, [sp, #76]
  50b300:	e5943034 	ldr	r3, [r4, #52]
  50b304:	e28d0070 	add	r0, sp, #112	; 0x70
  50b308:	e5842034 	str	r2, [r4, #52]
  50b30c:	e5203024 	str	r3, [r0, #-36]!
  50b310:	ebfba5a5 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  50b314:	e5945004 	ldr	r5, [r4, #4]
  50b318:	e3550000 	cmp	r5, #0	; 0x0
  50b31c:	0a000031 	beq	50b3e8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5f4>
  50b320:	e5950004 	ldr	r0, [r5, #4]
  50b324:	e3500000 	cmp	r0, #0	; 0x0
  50b328:	0a00003a 	beq	50b418 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x624>
  50b32c:	e59f1228 	ldr	r1, [pc, #552]	; 50b55c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x768>
  50b330:	e3a02000 	mov	r2, #0	; 0x0
  50b334:	e08f1001 	add	r1, pc, r1
  50b338:	eb090cc5 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50b33c:	e5943038 	ldr	r3, [r4, #56]
  50b340:	e3530000 	cmp	r3, #0	; 0x0
  50b344:	e58d3048 	str	r3, [sp, #72]
  50b348:	01a02003 	moveq	r2, r3
  50b34c:	e1c405b2 	strh	r0, [r4, #82]
  50b350:	0a000004 	beq	50b368 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x574>
  50b354:	e2830004 	add	r0, r3, #4	; 0x4
  50b358:	e3a01001 	mov	r1, #1	; 0x1
  50b35c:	ebf9ee37 	bl	386c40 <__aeabi_uwrite8+0x610>
  50b360:	e59d2048 	ldr	r2, [sp, #72]
  50b364:	e5943038 	ldr	r3, [r4, #56]
  50b368:	e28d0070 	add	r0, sp, #112	; 0x70
  50b36c:	e5842038 	str	r2, [r4, #56]
  50b370:	e5203028 	str	r3, [r0, #-40]!
  50b374:	ebfba58c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  50b378:	e1a00006 	mov	r0, r6
  50b37c:	eb0a9876 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  50b380:	e28dd074 	add	sp, sp, #116	; 0x74
  50b384:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50b388:	e1a00007 	mov	r0, r7
  50b38c:	eb090a65 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  50b390:	e1a00007 	mov	r0, r7
  50b394:	ebfa04b2 	bl	38c664 <_ZdlPv>
  50b398:	eaffff2e 	b	50b058 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x264>
  50b39c:	e1a00006 	mov	r0, r6
  50b3a0:	eb090692 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50b3a4:	eafffea7 	b	50ae48 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x54>
  50b3a8:	e1a00007 	mov	r0, r7
  50b3ac:	eb09068f 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50b3b0:	eaffff08 	b	50afd8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1e4>
  50b3b4:	e1a00007 	mov	r0, r7
  50b3b8:	eb09068c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50b3bc:	eaffff14 	b	50b014 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x220>
  50b3c0:	e59f0198 	ldr	r0, [pc, #408]	; 50b560 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x76c>
  50b3c4:	e3a010a6 	mov	r1, #166	; 0xa6
  50b3c8:	e59f2194 	ldr	r2, [pc, #404]	; 50b564 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x770>
  50b3cc:	e59f3194 	ldr	r3, [pc, #404]	; 50b568 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x774>
  50b3d0:	e08f0000 	add	r0, pc, r0
  50b3d4:	e08f2002 	add	r2, pc, r2
  50b3d8:	e08f3003 	add	r3, pc, r3
  50b3dc:	ebf997e7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b3e0:	e5970004 	ldr	r0, [r7, #4]
  50b3e4:	eaffffb6 	b	50b2c4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x4d0>
  50b3e8:	e59f017c 	ldr	r0, [pc, #380]	; 50b56c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x778>
  50b3ec:	e3a010a6 	mov	r1, #166	; 0xa6
  50b3f0:	e59f2178 	ldr	r2, [pc, #376]	; 50b570 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x77c>
  50b3f4:	e59f3178 	ldr	r3, [pc, #376]	; 50b574 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x780>
  50b3f8:	e08f0000 	add	r0, pc, r0
  50b3fc:	e08f2002 	add	r2, pc, r2
  50b400:	e08f3003 	add	r3, pc, r3
  50b404:	ebf997dd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b408:	e5945004 	ldr	r5, [r4, #4]
  50b40c:	e5950004 	ldr	r0, [r5, #4]
  50b410:	e3500000 	cmp	r0, #0	; 0x0
  50b414:	1affffc4 	bne	50b32c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x538>
  50b418:	e59f0158 	ldr	r0, [pc, #344]	; 50b578 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x784>
  50b41c:	e3a010a6 	mov	r1, #166	; 0xa6
  50b420:	e59f2154 	ldr	r2, [pc, #340]	; 50b57c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x788>
  50b424:	e59f3154 	ldr	r3, [pc, #340]	; 50b580 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x78c>
  50b428:	e08f0000 	add	r0, pc, r0
  50b42c:	e08f2002 	add	r2, pc, r2
  50b430:	e08f3003 	add	r3, pc, r3
  50b434:	ebf997d1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b438:	e5950004 	ldr	r0, [r5, #4]
  50b43c:	eaffffba 	b	50b32c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x538>
  50b440:	e59f013c 	ldr	r0, [pc, #316]	; 50b584 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x790>
  50b444:	e3a010a6 	mov	r1, #166	; 0xa6
  50b448:	e59f2138 	ldr	r2, [pc, #312]	; 50b588 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x794>
  50b44c:	e59f3138 	ldr	r3, [pc, #312]	; 50b58c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x798>
  50b450:	e08f0000 	add	r0, pc, r0
  50b454:	e08f2002 	add	r2, pc, r2
  50b458:	e08f3003 	add	r3, pc, r3
  50b45c:	ebf997c7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b460:	e5947004 	ldr	r7, [r4, #4]
  50b464:	eaffff93 	b	50b2b8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x4c4>
  50b468:	e59f0120 	ldr	r0, [pc, #288]	; 50b590 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x79c>
  50b46c:	e3a010a6 	mov	r1, #166	; 0xa6
  50b470:	e59f211c 	ldr	r2, [pc, #284]	; 50b594 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7a0>
  50b474:	e59f311c 	ldr	r3, [pc, #284]	; 50b598 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7a4>
  50b478:	e08f0000 	add	r0, pc, r0
  50b47c:	e08f2002 	add	r2, pc, r2
  50b480:	e08f3003 	add	r3, pc, r3
  50b484:	ebf997bd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b488:	e5940038 	ldr	r0, [r4, #56]
  50b48c:	e3a01000 	mov	r1, #0	; 0x0
  50b490:	eb094d76 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  50b494:	e5940038 	ldr	r0, [r4, #56]
  50b498:	e3500000 	cmp	r0, #0	; 0x0
  50b49c:	1afffea7 	bne	50af40 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x14c>
  50b4a0:	e59f00f4 	ldr	r0, [pc, #244]	; 50b59c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7a8>
  50b4a4:	e3a010a6 	mov	r1, #166	; 0xa6
  50b4a8:	e59f20f0 	ldr	r2, [pc, #240]	; 50b5a0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7ac>
  50b4ac:	e59f30f0 	ldr	r3, [pc, #240]	; 50b5a4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7b0>
  50b4b0:	e08f0000 	add	r0, pc, r0
  50b4b4:	e08f2002 	add	r2, pc, r2
  50b4b8:	e08f3003 	add	r3, pc, r3
  50b4bc:	ebf997af 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b4c0:	e5940038 	ldr	r0, [r4, #56]
  50b4c4:	eafffe9d 	b	50af40 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x14c>
  50b4c8:	e59f00d8 	ldr	r0, [pc, #216]	; 50b5a8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7b4>
  50b4cc:	e3a010a6 	mov	r1, #166	; 0xa6
  50b4d0:	e59f20d4 	ldr	r2, [pc, #212]	; 50b5ac <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7b8>
  50b4d4:	e59f30d4 	ldr	r3, [pc, #212]	; 50b5b0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7bc>
  50b4d8:	e08f0000 	add	r0, pc, r0
  50b4dc:	e08f2002 	add	r2, pc, r2
  50b4e0:	e08f3003 	add	r3, pc, r3
  50b4e4:	ebf997a5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b4e8:	e594703c 	ldr	r7, [r4, #60]
  50b4ec:	e5970004 	ldr	r0, [r7, #4]
  50b4f0:	e3500000 	cmp	r0, #0	; 0x0
  50b4f4:	1afffee4 	bne	50b08c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x298>
  50b4f8:	e59f00b4 	ldr	r0, [pc, #180]	; 50b5b4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7c0>
  50b4fc:	e3a010a6 	mov	r1, #166	; 0xa6
  50b500:	e59f20b0 	ldr	r2, [pc, #176]	; 50b5b8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7c4>
  50b504:	e59f30b0 	ldr	r3, [pc, #176]	; 50b5bc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7c8>
  50b508:	e08f0000 	add	r0, pc, r0
  50b50c:	e08f2002 	add	r2, pc, r2
  50b510:	e08f3003 	add	r3, pc, r3
  50b514:	ebf99799 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b518:	e5970004 	ldr	r0, [r7, #4]
  50b51c:	eafffeda 	b	50b08c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x298>
  50b520:	3d4ccccd 	.word	0x3d4ccccd
  50b524:	3f333333 	.word	0x3f333333
  50b528:	3f0ccccd 	.word	0x3f0ccccd
  50b52c:	3f4ccccd 	.word	0x3f4ccccd
  50b530:	0097a694 	.word	0x0097a694
  50b534:	008391ac 	.word	0x008391ac
  50b538:	00839128 	.word	0x00839128
  50b53c:	0083911c 	.word	0x0083911c
  50b540:	00838fb8 	.word	0x00838fb8
  50b544:	00838f7c 	.word	0x00838f7c
  50b548:	00838e68 	.word	0x00838e68
  50b54c:	00838e3c 	.word	0x00838e3c
  50b550:	00838e04 	.word	0x00838e04
  50b554:	00838e04 	.word	0x00838e04
  50b558:	00838da0 	.word	0x00838da0
  50b55c:	00838d80 	.word	0x00838d80
  50b560:	0081e9c4 	.word	0x0081e9c4
  50b564:	00839850 	.word	0x00839850
  50b568:	0081e9f8 	.word	0x0081e9f8
  50b56c:	0081e99c 	.word	0x0081e99c
  50b570:	00839780 	.word	0x00839780
  50b574:	0081e9d0 	.word	0x0081e9d0
  50b578:	0081e96c 	.word	0x0081e96c
  50b57c:	008397f8 	.word	0x008397f8
  50b580:	0081e9a0 	.word	0x0081e9a0
  50b584:	0081e944 	.word	0x0081e944
  50b588:	00839728 	.word	0x00839728
  50b58c:	0081e978 	.word	0x0081e978
  50b590:	0081e91c 	.word	0x0081e91c
  50b594:	00839754 	.word	0x00839754
  50b598:	0081e950 	.word	0x0081e950
  50b59c:	0081e8e4 	.word	0x0081e8e4
  50b5a0:	0083971c 	.word	0x0083971c
  50b5a4:	0081e918 	.word	0x0081e918
  50b5a8:	0081e8bc 	.word	0x0081e8bc
  50b5ac:	008396a0 	.word	0x008396a0
  50b5b0:	0081e8f0 	.word	0x0081e8f0
  50b5b4:	0081e88c 	.word	0x0081e88c
  50b5b8:	00839718 	.word	0x00839718
  50b5bc:	0081e8c0 	.word	0x0081e8c0
  50b5c0:	0081e718 	.word	0x0081e718
  50b5c4:	008394f8 	.word	0x008394f8
  50b5c8:	0081e748 	.word	0x0081e748
  50b5cc:	00000848 	.word	0x00000848
  50b5d0:	0081e6d0 	.word	0x0081e6d0
  50b5d4:	008394b4 	.word	0x008394b4
  50b5d8:	0081e700 	.word	0x0081e700
  50b5dc:	0081e668 	.word	0x0081e668
  50b5e0:	008394f4 	.word	0x008394f4
  50b5e4:	0081e69c 	.word	0x0081e69c
  50b5e8:	0081e640 	.word	0x0081e640
  50b5ec:	00839424 	.word	0x00839424
  50b5f0:	0081e670 	.word	0x0081e670
  50b5f4:	0081e5dc 	.word	0x0081e5dc
  50b5f8:	00839468 	.word	0x00839468
  50b5fc:	0081e610 	.word	0x0081e610
  50b600:	0081e5b4 	.word	0x0081e5b4
  50b604:	00839398 	.word	0x00839398
  50b608:	0081e5e8 	.word	0x0081e5e8
  50b60c:	0081e584 	.word	0x0081e584
  50b610:	00839410 	.word	0x00839410
  50b614:	0081e5b8 	.word	0x0081e5b8
  50b618:	0081e55c 	.word	0x0081e55c
  50b61c:	00839340 	.word	0x00839340
  50b620:	0081e590 	.word	0x0081e590
  50b624:	0081e52c 	.word	0x0081e52c
  50b628:	008393b8 	.word	0x008393b8
  50b62c:	0081e560 	.word	0x0081e560
  50b630:	0081e504 	.word	0x0081e504
  50b634:	008392e8 	.word	0x008392e8
  50b638:	0081e538 	.word	0x0081e538
  50b63c:	0081e4d4 	.word	0x0081e4d4
  50b640:	00839360 	.word	0x00839360
  50b644:	0081e508 	.word	0x0081e508
  50b648:	0081e4ac 	.word	0x0081e4ac
  50b64c:	00839290 	.word	0x00839290
  50b650:	0081e4e0 	.word	0x0081e4e0
  50b654:	0081e47c 	.word	0x0081e47c
  50b658:	00839308 	.word	0x00839308
  50b65c:	0081e4b0 	.word	0x0081e4b0
  50b660:	0081e454 	.word	0x0081e454
  50b664:	008391e0 	.word	0x008391e0
  50b668:	0081e488 	.word	0x0081e488
  50b66c:	e51f00b4 	ldr	r0, [pc, #-180]	; 50b5c0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7cc>
  50b670:	e3a010a6 	mov	r1, #166	; 0xa6
  50b674:	e51f20b8 	ldr	r2, [pc, #-184]	; 50b5c4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7d0>
  50b678:	e51f30b8 	ldr	r3, [pc, #-184]	; 50b5c8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7d4>
  50b67c:	e08f0000 	add	r0, pc, r0
  50b680:	e51fa0bc 	ldr	sl, [pc, #-188]	; 50b5cc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7d8>
  50b684:	e08f2002 	add	r2, pc, r2
  50b688:	e08f3003 	add	r3, pc, r3
  50b68c:	ebf9973b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b690:	e1d415b4 	ldrh	r1, [r4, #84]
  50b694:	e594003c 	ldr	r0, [r4, #60]
  50b698:	e3a02000 	mov	r2, #0	; 0x0
  50b69c:	e795300a 	ldr	r3, [r5, sl]
  50b6a0:	eb09dd6f 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50b6a4:	e594703c 	ldr	r7, [r4, #60]
  50b6a8:	e3570000 	cmp	r7, #0	; 0x0
  50b6ac:	11a08007 	movne	r8, r7
  50b6b0:	1afffe86 	bne	50b0d0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2dc>
  50b6b4:	e51f90ec 	ldr	r9, [pc, #-236]	; 50b5d0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7dc>
  50b6b8:	e3a010a6 	mov	r1, #166	; 0xa6
  50b6bc:	e51fb0f0 	ldr	fp, [pc, #-240]	; 50b5d4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7e0>
  50b6c0:	e51fc0f0 	ldr	ip, [pc, #-240]	; 50b5d8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7e4>
  50b6c4:	e08f9009 	add	r9, pc, r9
  50b6c8:	e08fb00b 	add	fp, pc, fp
  50b6cc:	e1a00009 	mov	r0, r9
  50b6d0:	e08fc00c 	add	ip, pc, ip
  50b6d4:	e1a0200b 	mov	r2, fp
  50b6d8:	e1a0300c 	mov	r3, ip
  50b6dc:	e58dc00c 	str	ip, [sp, #12]
  50b6e0:	ebf99726 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b6e4:	e594703c 	ldr	r7, [r4, #60]
  50b6e8:	e59dc00c 	ldr	ip, [sp, #12]
  50b6ec:	e3570000 	cmp	r7, #0	; 0x0
  50b6f0:	e1a08007 	mov	r8, r7
  50b6f4:	1afffe75 	bne	50b0d0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2dc>
  50b6f8:	e1a00009 	mov	r0, r9
  50b6fc:	e1a0200b 	mov	r2, fp
  50b700:	e1a0300c 	mov	r3, ip
  50b704:	e3a010a6 	mov	r1, #166	; 0xa6
  50b708:	ebf9971c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b70c:	e594703c 	ldr	r7, [r4, #60]
  50b710:	e5970004 	ldr	r0, [r7, #4]
  50b714:	e3500000 	cmp	r0, #0	; 0x0
  50b718:	1afffe6f 	bne	50b0dc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2e8>
  50b71c:	e51f0148 	ldr	r0, [pc, #-328]	; 50b5dc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7e8>
  50b720:	e3a010a6 	mov	r1, #166	; 0xa6
  50b724:	e51f214c 	ldr	r2, [pc, #-332]	; 50b5e0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7ec>
  50b728:	e51f314c 	ldr	r3, [pc, #-332]	; 50b5e4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7f0>
  50b72c:	e08f0000 	add	r0, pc, r0
  50b730:	e08f2002 	add	r2, pc, r2
  50b734:	e08f3003 	add	r3, pc, r3
  50b738:	ebf99710 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b73c:	e5970004 	ldr	r0, [r7, #4]
  50b740:	eafffe65 	b	50b0dc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2e8>
  50b744:	e51f7164 	ldr	r7, [pc, #-356]	; 50b5e8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7f4>
  50b748:	e3a010a6 	mov	r1, #166	; 0xa6
  50b74c:	e51f9168 	ldr	r9, [pc, #-360]	; 50b5ec <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7f8>
  50b750:	e51fb168 	ldr	fp, [pc, #-360]	; 50b5f0 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x7fc>
  50b754:	e08f7007 	add	r7, pc, r7
  50b758:	e08f9009 	add	r9, pc, r9
  50b75c:	e1a00007 	mov	r0, r7
  50b760:	e08fb00b 	add	fp, pc, fp
  50b764:	e1a02009 	mov	r2, r9
  50b768:	e1a0300b 	mov	r3, fp
  50b76c:	ebf99703 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b770:	e594803c 	ldr	r8, [r4, #60]
  50b774:	e3580000 	cmp	r8, #0	; 0x0
  50b778:	11a07008 	movne	r7, r8
  50b77c:	1afffe66 	bne	50b11c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x328>
  50b780:	e1a00007 	mov	r0, r7
  50b784:	e1a02009 	mov	r2, r9
  50b788:	e1a0300b 	mov	r3, fp
  50b78c:	e3a010a6 	mov	r1, #166	; 0xa6
  50b790:	ebf996fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b794:	e1a07008 	mov	r7, r8
  50b798:	e594803c 	ldr	r8, [r4, #60]
  50b79c:	e5980004 	ldr	r0, [r8, #4]
  50b7a0:	e3500000 	cmp	r0, #0	; 0x0
  50b7a4:	1afffe5f 	bne	50b128 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x334>
  50b7a8:	e51f01bc 	ldr	r0, [pc, #-444]	; 50b5f4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x800>
  50b7ac:	e3a010a6 	mov	r1, #166	; 0xa6
  50b7b0:	e51f21c0 	ldr	r2, [pc, #-448]	; 50b5f8 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x804>
  50b7b4:	e51f31c0 	ldr	r3, [pc, #-448]	; 50b5fc <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x808>
  50b7b8:	e08f0000 	add	r0, pc, r0
  50b7bc:	e08f2002 	add	r2, pc, r2
  50b7c0:	e08f3003 	add	r3, pc, r3
  50b7c4:	ebf996ed 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b7c8:	e5980004 	ldr	r0, [r8, #4]
  50b7cc:	eafffe55 	b	50b128 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x334>
  50b7d0:	e51f01d8 	ldr	r0, [pc, #-472]	; 50b600 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x80c>
  50b7d4:	e3a010a6 	mov	r1, #166	; 0xa6
  50b7d8:	e51f21dc 	ldr	r2, [pc, #-476]	; 50b604 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x810>
  50b7dc:	e51f31dc 	ldr	r3, [pc, #-476]	; 50b608 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x814>
  50b7e0:	e08f0000 	add	r0, pc, r0
  50b7e4:	e08f2002 	add	r2, pc, r2
  50b7e8:	e08f3003 	add	r3, pc, r3
  50b7ec:	ebf996e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b7f0:	e5947004 	ldr	r7, [r4, #4]
  50b7f4:	e5970004 	ldr	r0, [r7, #4]
  50b7f8:	e3500000 	cmp	r0, #0	; 0x0
  50b7fc:	1afffe74 	bne	50b1d4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3e0>
  50b800:	e51f01fc 	ldr	r0, [pc, #-508]	; 50b60c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x818>
  50b804:	e3a010a6 	mov	r1, #166	; 0xa6
  50b808:	e51f2200 	ldr	r2, [pc, #-512]	; 50b610 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x81c>
  50b80c:	e51f3200 	ldr	r3, [pc, #-512]	; 50b614 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x820>
  50b810:	e08f0000 	add	r0, pc, r0
  50b814:	e08f2002 	add	r2, pc, r2
  50b818:	e08f3003 	add	r3, pc, r3
  50b81c:	ebf996d7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b820:	e5970004 	ldr	r0, [r7, #4]
  50b824:	eafffe6a 	b	50b1d4 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x3e0>
  50b828:	e51f0218 	ldr	r0, [pc, #-536]	; 50b618 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x824>
  50b82c:	e3a010a6 	mov	r1, #166	; 0xa6
  50b830:	e51f221c 	ldr	r2, [pc, #-540]	; 50b61c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x828>
  50b834:	e51f321c 	ldr	r3, [pc, #-540]	; 50b620 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x82c>
  50b838:	e08f0000 	add	r0, pc, r0
  50b83c:	e08f2002 	add	r2, pc, r2
  50b840:	e08f3003 	add	r3, pc, r3
  50b844:	ebf996cd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b848:	e5947004 	ldr	r7, [r4, #4]
  50b84c:	e5970004 	ldr	r0, [r7, #4]
  50b850:	e3500000 	cmp	r0, #0	; 0x0
  50b854:	1afffe6d 	bne	50b210 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x41c>
  50b858:	e51f023c 	ldr	r0, [pc, #-572]	; 50b624 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x830>
  50b85c:	e3a010a6 	mov	r1, #166	; 0xa6
  50b860:	e51f2240 	ldr	r2, [pc, #-576]	; 50b628 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x834>
  50b864:	e51f3240 	ldr	r3, [pc, #-576]	; 50b62c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x838>
  50b868:	e08f0000 	add	r0, pc, r0
  50b86c:	e08f2002 	add	r2, pc, r2
  50b870:	e08f3003 	add	r3, pc, r3
  50b874:	ebf996c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b878:	e5970004 	ldr	r0, [r7, #4]
  50b87c:	eafffe63 	b	50b210 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x41c>
  50b880:	e51f0258 	ldr	r0, [pc, #-600]	; 50b630 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x83c>
  50b884:	e3a010a6 	mov	r1, #166	; 0xa6
  50b888:	e51f225c 	ldr	r2, [pc, #-604]	; 50b634 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x840>
  50b88c:	e51f325c 	ldr	r3, [pc, #-604]	; 50b638 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x844>
  50b890:	e08f0000 	add	r0, pc, r0
  50b894:	e08f2002 	add	r2, pc, r2
  50b898:	e08f3003 	add	r3, pc, r3
  50b89c:	ebf996b7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b8a0:	e5947004 	ldr	r7, [r4, #4]
  50b8a4:	e5970004 	ldr	r0, [r7, #4]
  50b8a8:	e3500000 	cmp	r0, #0	; 0x0
  50b8ac:	1afffe68 	bne	50b254 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x460>
  50b8b0:	e51f027c 	ldr	r0, [pc, #-636]	; 50b63c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x848>
  50b8b4:	e3a010a6 	mov	r1, #166	; 0xa6
  50b8b8:	e51f2280 	ldr	r2, [pc, #-640]	; 50b640 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x84c>
  50b8bc:	e51f3280 	ldr	r3, [pc, #-640]	; 50b644 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x850>
  50b8c0:	e08f0000 	add	r0, pc, r0
  50b8c4:	e08f2002 	add	r2, pc, r2
  50b8c8:	e08f3003 	add	r3, pc, r3
  50b8cc:	ebf996ab 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b8d0:	e5970004 	ldr	r0, [r7, #4]
  50b8d4:	eafffe5e 	b	50b254 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x460>
  50b8d8:	e51f0298 	ldr	r0, [pc, #-664]	; 50b648 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x854>
  50b8dc:	e3a010a6 	mov	r1, #166	; 0xa6
  50b8e0:	e51f229c 	ldr	r2, [pc, #-668]	; 50b64c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x858>
  50b8e4:	e51f329c 	ldr	r3, [pc, #-668]	; 50b650 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x85c>
  50b8e8:	e08f0000 	add	r0, pc, r0
  50b8ec:	e08f2002 	add	r2, pc, r2
  50b8f0:	e08f3003 	add	r3, pc, r3
  50b8f4:	ebf996a1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b8f8:	e5947004 	ldr	r7, [r4, #4]
  50b8fc:	e5970004 	ldr	r0, [r7, #4]
  50b900:	e3500000 	cmp	r0, #0	; 0x0
  50b904:	1afffe61 	bne	50b290 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x49c>
  50b908:	e51f02bc 	ldr	r0, [pc, #-700]	; 50b654 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x860>
  50b90c:	e3a010a6 	mov	r1, #166	; 0xa6
  50b910:	e51f22c0 	ldr	r2, [pc, #-704]	; 50b658 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x864>
  50b914:	e51f32c0 	ldr	r3, [pc, #-704]	; 50b65c <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x868>
  50b918:	e08f0000 	add	r0, pc, r0
  50b91c:	e08f2002 	add	r2, pc, r2
  50b920:	e08f3003 	add	r3, pc, r3
  50b924:	ebf99695 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b928:	e5970004 	ldr	r0, [r7, #4]
  50b92c:	eafffe57 	b	50b290 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x49c>
  50b930:	e51f02d8 	ldr	r0, [pc, #-728]	; 50b660 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x86c>
  50b934:	e3a010a6 	mov	r1, #166	; 0xa6
  50b938:	e51f22dc 	ldr	r2, [pc, #-732]	; 50b664 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x870>
  50b93c:	e51f32dc 	ldr	r3, [pc, #-732]	; 50b668 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x874>
  50b940:	e08f0000 	add	r0, pc, r0
  50b944:	e08f2002 	add	r2, pc, r2
  50b948:	e08f3003 	add	r3, pc, r3
  50b94c:	ebf9968b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50b950:	e5163004 	ldr	r3, [r6, #-4]
  50b954:	eafffd49 	b	50ae80 <_ZN11PostEffects18EffectParamBloomHD4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x8c>
