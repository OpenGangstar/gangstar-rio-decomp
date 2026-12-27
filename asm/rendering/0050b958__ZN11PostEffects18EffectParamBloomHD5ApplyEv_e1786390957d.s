/* _ZN11PostEffects18EffectParamBloomHD5ApplyEv
 * PostEffects::EffectParamBloomHD::Apply()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16575
 * Address: 0x0050b958  Size: 0x4f0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 16575
 * Status: analysis listing
 */

0050b958 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv>:
  50b958:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  50b95c:	e1a04000 	mov	r4, r0
  50b960:	e24dd018 	sub	sp, sp, #24	; 0x18
  50b964:	e59f53d0 	ldr	r5, [pc, #976]	; 50bd3c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3e4>
  50b968:	ebfffbce 	bl	50a8a8 <_ZN11PostEffects11EffectParam5ApplyEv>
  50b96c:	e5940004 	ldr	r0, [r4, #4]
  50b970:	e08f5005 	add	r5, pc, r5
  50b974:	e3500000 	cmp	r0, #0	; 0x0
  50b978:	0a000090 	beq	50bbc0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x268>
  50b97c:	e1d414ba 	ldrh	r1, [r4, #74]
  50b980:	e3a02000 	mov	r2, #0	; 0x0
  50b984:	e2843010 	add	r3, r4, #16	; 0x10
  50b988:	eb09dc3d 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50b98c:	e5940004 	ldr	r0, [r4, #4]
  50b990:	e3500000 	cmp	r0, #0	; 0x0
  50b994:	0a000099 	beq	50bc00 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x2a8>
  50b998:	e1d414bc 	ldrh	r1, [r4, #76]
  50b99c:	e3a02000 	mov	r2, #0	; 0x0
  50b9a0:	e284301c 	add	r3, r4, #28	; 0x1c
  50b9a4:	eb09dc36 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50b9a8:	e5940004 	ldr	r0, [r4, #4]
  50b9ac:	e3500000 	cmp	r0, #0	; 0x0
  50b9b0:	0a0000a2 	beq	50bc40 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x2e8>
  50b9b4:	e1d414be 	ldrh	r1, [r4, #78]
  50b9b8:	e3a02000 	mov	r2, #0	; 0x0
  50b9bc:	e2843028 	add	r3, r4, #40	; 0x28
  50b9c0:	eb09dc2f 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50b9c4:	e5940004 	ldr	r0, [r4, #4]
  50b9c8:	e3500000 	cmp	r0, #0	; 0x0
  50b9cc:	0a0000ab 	beq	50bc80 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x328>
  50b9d0:	ed947a03 	flds	s14, [r4, #12]
  50b9d4:	eddf7ad7 	flds	s15, [pc, #860]
  50b9d8:	ee677a27 	fmuls	s15, s14, s15
  50b9dc:	e1d414b8 	ldrh	r1, [r4, #72]
  50b9e0:	e28d3018 	add	r3, sp, #24	; 0x18
  50b9e4:	e3a02000 	mov	r2, #0	; 0x0
  50b9e8:	ed637a01 	fstmdbs	r3!, {s15}
  50b9ec:	eb09dbb7 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  50b9f0:	e5940004 	ldr	r0, [r4, #4]
  50b9f4:	e3500000 	cmp	r0, #0	; 0x0
  50b9f8:	0a0000aa 	beq	50bca8 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x350>
  50b9fc:	e59f733c 	ldr	r7, [pc, #828]	; 50bd40 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3e8>
  50ba00:	e3a02000 	mov	r2, #0	; 0x0
  50ba04:	e59f6338 	ldr	r6, [pc, #824]	; 50bd44 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3ec>
  50ba08:	e1d415b0 	ldrh	r1, [r4, #80]
  50ba0c:	e795c007 	ldr	ip, [r5, r7]
  50ba10:	e7953006 	ldr	r3, [r5, r6]
  50ba14:	e5dcc000 	ldrb	ip, [ip]
  50ba18:	e083310c 	add	r3, r3, ip, lsl #2
  50ba1c:	eb09dc90 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ba20:	e5940004 	ldr	r0, [r4, #4]
  50ba24:	e3500000 	cmp	r0, #0	; 0x0
  50ba28:	0a0000a8 	beq	50bcd0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x378>
  50ba2c:	e1d415b2 	ldrh	r1, [r4, #82]
  50ba30:	e3a02000 	mov	r2, #0	; 0x0
  50ba34:	e2843038 	add	r3, r4, #56	; 0x38
  50ba38:	eb09dc89 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ba3c:	e594003c 	ldr	r0, [r4, #60]
  50ba40:	e3500000 	cmp	r0, #0	; 0x0
  50ba44:	0a0000b1 	beq	50bd10 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3b8>
  50ba48:	e795c007 	ldr	ip, [r5, r7]
  50ba4c:	e3a02000 	mov	r2, #0	; 0x0
  50ba50:	e7953006 	ldr	r3, [r5, r6]
  50ba54:	e1d415b4 	ldrh	r1, [r4, #84]
  50ba58:	e5dcc000 	ldrb	ip, [ip]
  50ba5c:	e083310c 	add	r3, r3, ip, lsl #2
  50ba60:	eb09dc7f 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ba64:	e594603c 	ldr	r6, [r4, #60]
  50ba68:	e3560000 	cmp	r6, #0	; 0x0
  50ba6c:	11a07006 	movne	r7, r6
  50ba70:	0a0000d2 	beq	50bdc0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x468>
  50ba74:	e5960004 	ldr	r0, [r6, #4]
  50ba78:	e3500000 	cmp	r0, #0	; 0x0
  50ba7c:	0a0000e7 	beq	50be20 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x4c8>
  50ba80:	e59f12c0 	ldr	r1, [pc, #704]	; 50bd48 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3f0>
  50ba84:	e3a02000 	mov	r2, #0	; 0x0
  50ba88:	e284603c 	add	r6, r4, #60	; 0x3c
  50ba8c:	e08f1001 	add	r1, pc, r1
  50ba90:	eb090aef 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50ba94:	ed947a03 	flds	s14, [r4, #12]
  50ba98:	eddf7aa6 	flds	s15, [pc, #664]
  50ba9c:	ee677a27 	fmuls	s15, s14, s15
  50baa0:	e28d3018 	add	r3, sp, #24	; 0x18
  50baa4:	e3a02000 	mov	r2, #0	; 0x0
  50baa8:	ee17ca90 	fmrs	ip, s15
  50baac:	e523c008 	str	ip, [r3, #-8]!
  50bab0:	e1a01000 	mov	r1, r0
  50bab4:	e1a00007 	mov	r0, r7
  50bab8:	eb09db84 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  50babc:	ebfa16c1 	bl	3915c8 <_Z14GetVideoDriverv>
  50bac0:	e2841044 	add	r1, r4, #68	; 0x44
  50bac4:	e1a07000 	mov	r7, r0
  50bac8:	e5903000 	ldr	r3, [r0]
  50bacc:	e1a0e00f 	mov	lr, pc
  50bad0:	e593f070 	ldr	pc, [r3, #112]
  50bad4:	e1a00007 	mov	r0, r7
  50bad8:	e5973000 	ldr	r3, [r7]
  50badc:	e3e01000 	mvn	r1, #0	; 0x0
  50bae0:	e1a0e00f 	mov	lr, pc
  50bae4:	e593f08c 	ldr	pc, [r3, #140]
  50bae8:	e594003c 	ldr	r0, [r4, #60]
  50baec:	e3500000 	cmp	r0, #0	; 0x0
  50baf0:	03a020ff 	moveq	r2, #255	; 0xff
  50baf4:	0a000001 	beq	50bb00 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x1a8>
  50baf8:	eb08ffcd 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  50bafc:	e1a02000 	mov	r2, r0
  50bb00:	e1a01006 	mov	r1, r6
  50bb04:	e3a03000 	mov	r3, #0	; 0x0
  50bb08:	e1a00007 	mov	r0, r7
  50bb0c:	eb09b137 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  50bb10:	e5973000 	ldr	r3, [r7]
  50bb14:	e1a00007 	mov	r0, r7
  50bb18:	e1a0e00f 	mov	lr, pc
  50bb1c:	e593f014 	ldr	pc, [r3, #20]
  50bb20:	e1a00007 	mov	r0, r7
  50bb24:	e3a01002 	mov	r1, #2	; 0x2
  50bb28:	e3a02000 	mov	r2, #0	; 0x0
  50bb2c:	e5973000 	ldr	r3, [r7]
  50bb30:	e5974078 	ldr	r4, [r7, #120]
  50bb34:	e1a0e00f 	mov	lr, pc
  50bb38:	e593f084 	ldr	pc, [r3, #132]
  50bb3c:	e59f3208 	ldr	r3, [pc, #520]	; 50bd4c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3f4>
  50bb40:	e1a00007 	mov	r0, r7
  50bb44:	e597c000 	ldr	ip, [r7]
  50bb48:	e3a02000 	mov	r2, #0	; 0x0
  50bb4c:	e7e040d4 	ubfx	r4, r4, #1, #1
  50bb50:	e58d2000 	str	r2, [sp]
  50bb54:	e7951003 	ldr	r1, [r5, r3]
  50bb58:	e59f31f0 	ldr	r3, [pc, #496]	; 50bd50 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3f8>
  50bb5c:	e1a02001 	mov	r2, r1
  50bb60:	e08f3003 	add	r3, pc, r3
  50bb64:	e1a0e00f 	mov	lr, pc
  50bb68:	e59cf034 	ldr	pc, [ip, #52]
  50bb6c:	e1a02004 	mov	r2, r4
  50bb70:	e3a01002 	mov	r1, #2	; 0x2
  50bb74:	e1a00007 	mov	r0, r7
  50bb78:	e5973000 	ldr	r3, [r7]
  50bb7c:	e1a0e00f 	mov	lr, pc
  50bb80:	e593f084 	ldr	pc, [r3, #132]
  50bb84:	e5973000 	ldr	r3, [r7]
  50bb88:	e1a00007 	mov	r0, r7
  50bb8c:	e1a0e00f 	mov	lr, pc
  50bb90:	e593f018 	ldr	pc, [r3, #24]
  50bb94:	e28d000c 	add	r0, sp, #12	; 0xc
  50bb98:	e1a01007 	mov	r1, r7
  50bb9c:	e5973000 	ldr	r3, [r7]
  50bba0:	e1a0e00f 	mov	lr, pc
  50bba4:	e593f074 	ldr	pc, [r3, #116]
  50bba8:	e59d000c 	ldr	r0, [sp, #12]
  50bbac:	e3500000 	cmp	r0, #0	; 0x0
  50bbb0:	0a000000 	beq	50bbb8 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x260>
  50bbb4:	ebf9f688 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50bbb8:	e28dd018 	add	sp, sp, #24	; 0x18
  50bbbc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  50bbc0:	e59f018c 	ldr	r0, [pc, #396]	; 50bd54 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x3fc>
  50bbc4:	e3a010a6 	mov	r1, #166	; 0xa6
  50bbc8:	e59f2188 	ldr	r2, [pc, #392]	; 50bd58 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x400>
  50bbcc:	e59f3188 	ldr	r3, [pc, #392]	; 50bd5c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x404>
  50bbd0:	e08f0000 	add	r0, pc, r0
  50bbd4:	e08f2002 	add	r2, pc, r2
  50bbd8:	e08f3003 	add	r3, pc, r3
  50bbdc:	ebf995e7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bbe0:	e5940004 	ldr	r0, [r4, #4]
  50bbe4:	e1d414ba 	ldrh	r1, [r4, #74]
  50bbe8:	e3a02000 	mov	r2, #0	; 0x0
  50bbec:	e2843010 	add	r3, r4, #16	; 0x10
  50bbf0:	eb09dba3 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50bbf4:	e5940004 	ldr	r0, [r4, #4]
  50bbf8:	e3500000 	cmp	r0, #0	; 0x0
  50bbfc:	1affff65 	bne	50b998 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x40>
  50bc00:	e59f0158 	ldr	r0, [pc, #344]	; 50bd60 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x408>
  50bc04:	e3a010a6 	mov	r1, #166	; 0xa6
  50bc08:	e59f2154 	ldr	r2, [pc, #340]	; 50bd64 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x40c>
  50bc0c:	e59f3154 	ldr	r3, [pc, #340]	; 50bd68 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x410>
  50bc10:	e08f0000 	add	r0, pc, r0
  50bc14:	e08f2002 	add	r2, pc, r2
  50bc18:	e08f3003 	add	r3, pc, r3
  50bc1c:	ebf995d7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bc20:	e5940004 	ldr	r0, [r4, #4]
  50bc24:	e1d414bc 	ldrh	r1, [r4, #76]
  50bc28:	e3a02000 	mov	r2, #0	; 0x0
  50bc2c:	e284301c 	add	r3, r4, #28	; 0x1c
  50bc30:	eb09db93 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50bc34:	e5940004 	ldr	r0, [r4, #4]
  50bc38:	e3500000 	cmp	r0, #0	; 0x0
  50bc3c:	1affff5c 	bne	50b9b4 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x5c>
  50bc40:	e59f0124 	ldr	r0, [pc, #292]	; 50bd6c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x414>
  50bc44:	e3a010a6 	mov	r1, #166	; 0xa6
  50bc48:	e59f2120 	ldr	r2, [pc, #288]	; 50bd70 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x418>
  50bc4c:	e59f3120 	ldr	r3, [pc, #288]	; 50bd74 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x41c>
  50bc50:	e08f0000 	add	r0, pc, r0
  50bc54:	e08f2002 	add	r2, pc, r2
  50bc58:	e08f3003 	add	r3, pc, r3
  50bc5c:	ebf995c7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bc60:	e5940004 	ldr	r0, [r4, #4]
  50bc64:	e1d414be 	ldrh	r1, [r4, #78]
  50bc68:	e3a02000 	mov	r2, #0	; 0x0
  50bc6c:	e2843028 	add	r3, r4, #40	; 0x28
  50bc70:	eb09db83 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50bc74:	e5940004 	ldr	r0, [r4, #4]
  50bc78:	e3500000 	cmp	r0, #0	; 0x0
  50bc7c:	1affff53 	bne	50b9d0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x78>
  50bc80:	e59f00f0 	ldr	r0, [pc, #240]	; 50bd78 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x420>
  50bc84:	e3a010a6 	mov	r1, #166	; 0xa6
  50bc88:	e59f20ec 	ldr	r2, [pc, #236]	; 50bd7c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x424>
  50bc8c:	e59f30ec 	ldr	r3, [pc, #236]	; 50bd80 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x428>
  50bc90:	e08f0000 	add	r0, pc, r0
  50bc94:	e08f2002 	add	r2, pc, r2
  50bc98:	e08f3003 	add	r3, pc, r3
  50bc9c:	ebf995b7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bca0:	e5940004 	ldr	r0, [r4, #4]
  50bca4:	eaffff49 	b	50b9d0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x78>
  50bca8:	e59f00d4 	ldr	r0, [pc, #212]	; 50bd84 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x42c>
  50bcac:	e3a010a6 	mov	r1, #166	; 0xa6
  50bcb0:	e59f20d0 	ldr	r2, [pc, #208]	; 50bd88 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x430>
  50bcb4:	e59f30d0 	ldr	r3, [pc, #208]	; 50bd8c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x434>
  50bcb8:	e08f0000 	add	r0, pc, r0
  50bcbc:	e08f2002 	add	r2, pc, r2
  50bcc0:	e08f3003 	add	r3, pc, r3
  50bcc4:	ebf995ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bcc8:	e5940004 	ldr	r0, [r4, #4]
  50bccc:	eaffff4a 	b	50b9fc <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0xa4>
  50bcd0:	e59f00b8 	ldr	r0, [pc, #184]	; 50bd90 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x438>
  50bcd4:	e3a010a6 	mov	r1, #166	; 0xa6
  50bcd8:	e59f20b4 	ldr	r2, [pc, #180]	; 50bd94 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x43c>
  50bcdc:	e59f30b4 	ldr	r3, [pc, #180]	; 50bd98 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x440>
  50bce0:	e08f0000 	add	r0, pc, r0
  50bce4:	e08f2002 	add	r2, pc, r2
  50bce8:	e08f3003 	add	r3, pc, r3
  50bcec:	ebf995a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bcf0:	e5940004 	ldr	r0, [r4, #4]
  50bcf4:	e1d415b2 	ldrh	r1, [r4, #82]
  50bcf8:	e3a02000 	mov	r2, #0	; 0x0
  50bcfc:	e2843038 	add	r3, r4, #56	; 0x38
  50bd00:	eb09dbd7 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50bd04:	e594003c 	ldr	r0, [r4, #60]
  50bd08:	e3500000 	cmp	r0, #0	; 0x0
  50bd0c:	1affff4d 	bne	50ba48 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0xf0>
  50bd10:	e59f0084 	ldr	r0, [pc, #132]	; 50bd9c <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x444>
  50bd14:	e3a010a6 	mov	r1, #166	; 0xa6
  50bd18:	e59f2080 	ldr	r2, [pc, #128]	; 50bda0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x448>
  50bd1c:	e59f3080 	ldr	r3, [pc, #128]	; 50bda4 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x44c>
  50bd20:	e08f0000 	add	r0, pc, r0
  50bd24:	e08f2002 	add	r2, pc, r2
  50bd28:	e08f3003 	add	r3, pc, r3
  50bd2c:	ebf99593 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bd30:	e594003c 	ldr	r0, [r4, #60]
  50bd34:	eaffff43 	b	50ba48 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0xf0>
  50bd38:	3a800000 	.word	0x3a800000
  50bd3c:	00979b34 	.word	0x00979b34
  50bd40:	000021e4 	.word	0x000021e4
  50bd44:	00000848 	.word	0x00000848
  50bd48:	00838610 	.word	0x00838610
  50bd4c:	000043fc 	.word	0x000043fc
  50bd50:	00b22960 	.word	0x00b22960
  50bd54:	0081e1c4 	.word	0x0081e1c4
  50bd58:	00838fa8 	.word	0x00838fa8
  50bd5c:	0081e1f8 	.word	0x0081e1f8
  50bd60:	0081e184 	.word	0x0081e184
  50bd64:	00838f68 	.word	0x00838f68
  50bd68:	0081e1b8 	.word	0x0081e1b8
  50bd6c:	0081e144 	.word	0x0081e144
  50bd70:	00838f28 	.word	0x00838f28
  50bd74:	0081e178 	.word	0x0081e178
  50bd78:	0081e104 	.word	0x0081e104
  50bd7c:	00838ee8 	.word	0x00838ee8
  50bd80:	0081e138 	.word	0x0081e138
  50bd84:	0081e0dc 	.word	0x0081e0dc
  50bd88:	00838ec0 	.word	0x00838ec0
  50bd8c:	0081e110 	.word	0x0081e110
  50bd90:	0081e0b4 	.word	0x0081e0b4
  50bd94:	00838e98 	.word	0x00838e98
  50bd98:	0081e0e8 	.word	0x0081e0e8
  50bd9c:	0081e074 	.word	0x0081e074
  50bda0:	00838e58 	.word	0x00838e58
  50bda4:	0081e0a8 	.word	0x0081e0a8
  50bda8:	0081dfc4 	.word	0x0081dfc4
  50bdac:	00838da8 	.word	0x00838da8
  50bdb0:	0081dff4 	.word	0x0081dff4
  50bdb4:	0081df64 	.word	0x0081df64
  50bdb8:	00838df0 	.word	0x00838df0
  50bdbc:	0081df98 	.word	0x0081df98
  50bdc0:	e51f8020 	ldr	r8, [pc, #-32]	; 50bda8 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x450>
  50bdc4:	e3a010a6 	mov	r1, #166	; 0xa6
  50bdc8:	e51fa024 	ldr	sl, [pc, #-36]	; 50bdac <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x454>
  50bdcc:	e51f9024 	ldr	r9, [pc, #-36]	; 50bdb0 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x458>
  50bdd0:	e08f8008 	add	r8, pc, r8
  50bdd4:	e08fa00a 	add	sl, pc, sl
  50bdd8:	e1a00008 	mov	r0, r8
  50bddc:	e08f9009 	add	r9, pc, r9
  50bde0:	e1a0200a 	mov	r2, sl
  50bde4:	e1a03009 	mov	r3, r9
  50bde8:	ebf99564 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50bdec:	e594603c 	ldr	r6, [r4, #60]
  50bdf0:	e3560000 	cmp	r6, #0	; 0x0
  50bdf4:	e1a07006 	mov	r7, r6
  50bdf8:	1affff1d 	bne	50ba74 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x11c>
  50bdfc:	e1a00008 	mov	r0, r8
  50be00:	e1a0200a 	mov	r2, sl
  50be04:	e1a03009 	mov	r3, r9
  50be08:	e3a010a6 	mov	r1, #166	; 0xa6
  50be0c:	ebf9955b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50be10:	e594603c 	ldr	r6, [r4, #60]
  50be14:	e5960004 	ldr	r0, [r6, #4]
  50be18:	e3500000 	cmp	r0, #0	; 0x0
  50be1c:	1affff17 	bne	50ba80 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x128>
  50be20:	e51f0074 	ldr	r0, [pc, #-116]	; 50bdb4 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x45c>
  50be24:	e3a010a6 	mov	r1, #166	; 0xa6
  50be28:	e51f2078 	ldr	r2, [pc, #-120]	; 50bdb8 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x460>
  50be2c:	e51f3078 	ldr	r3, [pc, #-120]	; 50bdbc <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x464>
  50be30:	e08f0000 	add	r0, pc, r0
  50be34:	e08f2002 	add	r2, pc, r2
  50be38:	e08f3003 	add	r3, pc, r3
  50be3c:	ebf9954f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50be40:	e5960004 	ldr	r0, [r6, #4]
  50be44:	eaffff0d 	b	50ba80 <_ZN11PostEffects18EffectParamBloomHD5ApplyEv+0x128>
