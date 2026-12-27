/* _ZN7Vehicle15changeEnvMapTexEb
 * Vehicle::changeEnvMapTex(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15292
 * Address: 0x0062ad40  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 15292
 * Status: analysis listing
 */

0062ad40 <_ZN7Vehicle15changeEnvMapTexEb>:
  62ad40:	e3500000 	cmp	r0, #0	; 0x0
  62ad44:	e92d4030 	push	{r4, r5, lr}
  62ad48:	e24dd00c 	sub	sp, sp, #12	; 0xc
  62ad4c:	1a000018 	bne	62adb4 <_ZN7Vehicle15changeEnvMapTexEb+0x74>
  62ad50:	e59f5068 	ldr	r5, [pc, #104]	; 62adc0 <_ZN7Vehicle15changeEnvMapTexEb+0x80>
  62ad54:	e08f5005 	add	r5, pc, r5
  62ad58:	ebf59a1a 	bl	3915c8 <_Z14GetVideoDriverv>
  62ad5c:	e28d4004 	add	r4, sp, #4	; 0x4
  62ad60:	e1a02005 	mov	r2, r5
  62ad64:	e3a03000 	mov	r3, #0	; 0x0
  62ad68:	e59010c8 	ldr	r1, [r0, #200]
  62ad6c:	e1a00004 	mov	r0, r4
  62ad70:	eb04b553 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  62ad74:	ebf59a13 	bl	3915c8 <_Z14GetVideoDriverv>
  62ad78:	e59050d0 	ldr	r5, [r0, #208]
  62ad7c:	ebf59a11 	bl	3915c8 <_Z14GetVideoDriverv>
  62ad80:	e59f103c 	ldr	r1, [pc, #60]	; 62adc4 <_ZN7Vehicle15changeEnvMapTexEb+0x84>
  62ad84:	e08f1001 	add	r1, pc, r1
  62ad88:	e59000d0 	ldr	r0, [r0, #208]
  62ad8c:	eb003100 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  62ad90:	e3a02000 	mov	r2, #0	; 0x0
  62ad94:	e1a03004 	mov	r3, r4
  62ad98:	e1a01000 	mov	r1, r0
  62ad9c:	e1a00005 	mov	r0, r5
  62ada0:	eb0042dc 	bl	63b918 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  62ada4:	e1a00004 	mov	r0, r4
  62ada8:	ebf726ff 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  62adac:	e28dd00c 	add	sp, sp, #12	; 0xc
  62adb0:	e8bd8030 	pop	{r4, r5, pc}
  62adb4:	e59f500c 	ldr	r5, [pc, #12]	; 62adc8 <_ZN7Vehicle15changeEnvMapTexEb+0x88>
  62adb8:	e08f5005 	add	r5, pc, r5
  62adbc:	eaffffe5 	b	62ad58 <_ZN7Vehicle15changeEnvMapTexEb+0x18>
  62adc0:	0072a724 	.word	0x0072a724
  62adc4:	0072a714 	.word	0x0072a714
  62adc8:	00703d3c 	.word	0x00703d3c
