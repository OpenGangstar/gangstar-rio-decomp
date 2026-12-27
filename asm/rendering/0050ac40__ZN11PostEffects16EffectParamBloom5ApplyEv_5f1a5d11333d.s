/* _ZN11PostEffects16EffectParamBloom5ApplyEv
 * PostEffects::EffectParamBloom::Apply()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14508
 * Address: 0x0050ac40  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 14508
 * Status: analysis listing
 */

0050ac40 <_ZN11PostEffects16EffectParamBloom5ApplyEv>:
  50ac40:	e92d4010 	push	{r4, lr}
  50ac44:	e1a04000 	mov	r4, r0
  50ac48:	ebffff16 	bl	50a8a8 <_ZN11PostEffects11EffectParam5ApplyEv>
  50ac4c:	e5940004 	ldr	r0, [r4, #4]
  50ac50:	e3500000 	cmp	r0, #0	; 0x0
  50ac54:	0a00001e 	beq	50acd4 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x94>
  50ac58:	e1d413b0 	ldrh	r1, [r4, #48]
  50ac5c:	e3a02000 	mov	r2, #0	; 0x0
  50ac60:	e2843008 	add	r3, r4, #8	; 0x8
  50ac64:	eb09df86 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ac68:	e5940004 	ldr	r0, [r4, #4]
  50ac6c:	e3500000 	cmp	r0, #0	; 0x0
  50ac70:	0a000027 	beq	50ad14 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0xd4>
  50ac74:	e1d413b2 	ldrh	r1, [r4, #50]
  50ac78:	e3a02000 	mov	r2, #0	; 0x0
  50ac7c:	e2843014 	add	r3, r4, #20	; 0x14
  50ac80:	eb09df7f 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ac84:	e5940004 	ldr	r0, [r4, #4]
  50ac88:	e3500000 	cmp	r0, #0	; 0x0
  50ac8c:	0a000030 	beq	50ad54 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x114>
  50ac90:	e1d413b4 	ldrh	r1, [r4, #52]
  50ac94:	e3a02000 	mov	r2, #0	; 0x0
  50ac98:	e2843020 	add	r3, r4, #32	; 0x20
  50ac9c:	eb09df78 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50aca0:	e5940004 	ldr	r0, [r4, #4]
  50aca4:	e3500000 	cmp	r0, #0	; 0x0
  50aca8:	0a000039 	beq	50ad94 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x154>
  50acac:	e59f3108 	ldr	r3, [pc, #264]	; 50adbc <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x17c>
  50acb0:	e3a02000 	mov	r2, #0	; 0x0
  50acb4:	e1d413b6 	ldrh	r1, [r4, #54]
  50acb8:	e79f3003 	ldr	r3, [pc, r3]
  50acbc:	e5d3c000 	ldrb	ip, [r3]
  50acc0:	e59f30f8 	ldr	r3, [pc, #248]	; 50adc0 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x180>
  50acc4:	e79f3003 	ldr	r3, [pc, r3]
  50acc8:	e083310c 	add	r3, r3, ip, lsl #2
  50accc:	e8bd4010 	pop	{r4, lr}
  50acd0:	ea09dfe3 	b	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50acd4:	e59f00e8 	ldr	r0, [pc, #232]	; 50adc4 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x184>
  50acd8:	e3a010a6 	mov	r1, #166	; 0xa6
  50acdc:	e59f20e4 	ldr	r2, [pc, #228]	; 50adc8 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x188>
  50ace0:	e59f30e4 	ldr	r3, [pc, #228]	; 50adcc <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x18c>
  50ace4:	e08f0000 	add	r0, pc, r0
  50ace8:	e08f2002 	add	r2, pc, r2
  50acec:	e08f3003 	add	r3, pc, r3
  50acf0:	ebf999a2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50acf4:	e5940004 	ldr	r0, [r4, #4]
  50acf8:	e1d413b0 	ldrh	r1, [r4, #48]
  50acfc:	e3a02000 	mov	r2, #0	; 0x0
  50ad00:	e2843008 	add	r3, r4, #8	; 0x8
  50ad04:	eb09df5e 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ad08:	e5940004 	ldr	r0, [r4, #4]
  50ad0c:	e3500000 	cmp	r0, #0	; 0x0
  50ad10:	1affffd7 	bne	50ac74 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x34>
  50ad14:	e59f00b4 	ldr	r0, [pc, #180]	; 50add0 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x190>
  50ad18:	e3a010a6 	mov	r1, #166	; 0xa6
  50ad1c:	e59f20b0 	ldr	r2, [pc, #176]	; 50add4 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x194>
  50ad20:	e59f30b0 	ldr	r3, [pc, #176]	; 50add8 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x198>
  50ad24:	e08f0000 	add	r0, pc, r0
  50ad28:	e08f2002 	add	r2, pc, r2
  50ad2c:	e08f3003 	add	r3, pc, r3
  50ad30:	ebf99992 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50ad34:	e5940004 	ldr	r0, [r4, #4]
  50ad38:	e1d413b2 	ldrh	r1, [r4, #50]
  50ad3c:	e3a02000 	mov	r2, #0	; 0x0
  50ad40:	e2843014 	add	r3, r4, #20	; 0x14
  50ad44:	eb09df4e 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ad48:	e5940004 	ldr	r0, [r4, #4]
  50ad4c:	e3500000 	cmp	r0, #0	; 0x0
  50ad50:	1affffce 	bne	50ac90 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x50>
  50ad54:	e59f0080 	ldr	r0, [pc, #128]	; 50addc <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x19c>
  50ad58:	e3a010a6 	mov	r1, #166	; 0xa6
  50ad5c:	e59f207c 	ldr	r2, [pc, #124]	; 50ade0 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x1a0>
  50ad60:	e59f307c 	ldr	r3, [pc, #124]	; 50ade4 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x1a4>
  50ad64:	e08f0000 	add	r0, pc, r0
  50ad68:	e08f2002 	add	r2, pc, r2
  50ad6c:	e08f3003 	add	r3, pc, r3
  50ad70:	ebf99982 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50ad74:	e5940004 	ldr	r0, [r4, #4]
  50ad78:	e1d413b4 	ldrh	r1, [r4, #52]
  50ad7c:	e3a02000 	mov	r2, #0	; 0x0
  50ad80:	e2843020 	add	r3, r4, #32	; 0x20
  50ad84:	eb09df3e 	bl	782a84 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50ad88:	e5940004 	ldr	r0, [r4, #4]
  50ad8c:	e3500000 	cmp	r0, #0	; 0x0
  50ad90:	1affffc5 	bne	50acac <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x6c>
  50ad94:	e59f004c 	ldr	r0, [pc, #76]	; 50ade8 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x1a8>
  50ad98:	e3a010a6 	mov	r1, #166	; 0xa6
  50ad9c:	e59f2048 	ldr	r2, [pc, #72]	; 50adec <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x1ac>
  50ada0:	e59f3048 	ldr	r3, [pc, #72]	; 50adf0 <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x1b0>
  50ada4:	e08f0000 	add	r0, pc, r0
  50ada8:	e08f2002 	add	r2, pc, r2
  50adac:	e08f3003 	add	r3, pc, r3
  50adb0:	ebf99972 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50adb4:	e5940004 	ldr	r0, [r4, #4]
  50adb8:	eaffffbb 	b	50acac <_ZN11PostEffects16EffectParamBloom5ApplyEv+0x6c>
  50adbc:	0097c9d0 	.word	0x0097c9d0
  50adc0:	0097b028 	.word	0x0097b028
  50adc4:	0081f0b0 	.word	0x0081f0b0
  50adc8:	00839e94 	.word	0x00839e94
  50adcc:	0081f0e4 	.word	0x0081f0e4
  50add0:	0081f070 	.word	0x0081f070
  50add4:	00839e54 	.word	0x00839e54
  50add8:	0081f0a4 	.word	0x0081f0a4
  50addc:	0081f030 	.word	0x0081f030
  50ade0:	00839e14 	.word	0x00839e14
  50ade4:	0081f064 	.word	0x0081f064
  50ade8:	0081eff0 	.word	0x0081eff0
  50adec:	00839dd4 	.word	0x00839dd4
  50adf0:	0081f024 	.word	0x0081f024
