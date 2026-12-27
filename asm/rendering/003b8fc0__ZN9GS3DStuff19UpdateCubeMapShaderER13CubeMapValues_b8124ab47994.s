/* _ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues
 * GS3DStuff::UpdateCubeMapShader(CubeMapValues&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24975
 * Address: 0x003b8fc0  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 24975
 * Status: analysis listing
 */

003b8fc0 <_ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues>:
  3b8fc0:	e92d4070 	push	{r4, r5, r6, lr}
  3b8fc4:	e1a04000 	mov	r4, r0
  3b8fc8:	ebff617e 	bl	3915c8 <_Z14GetVideoDriverv>
  3b8fcc:	e59050d0 	ldr	r5, [r0, #208]
  3b8fd0:	ebff617c 	bl	3915c8 <_Z14GetVideoDriverv>
  3b8fd4:	e59f10b0 	ldr	r1, [pc, #176]	; 3b908c <_ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues+0xcc>
  3b8fd8:	e08f1001 	add	r1, pc, r1
  3b8fdc:	e59000d0 	ldr	r0, [r0, #208]
  3b8fe0:	eb09f86b 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3b8fe4:	e2843004 	add	r3, r4, #4	; 0x4
  3b8fe8:	e3a02000 	mov	r2, #0	; 0x0
  3b8fec:	e1a01000 	mov	r1, r0
  3b8ff0:	e1a00005 	mov	r0, r5
  3b8ff4:	eb0a0bfa 	bl	63bfe4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE15setParameterCvtINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  3b8ff8:	ebff6172 	bl	3915c8 <_Z14GetVideoDriverv>
  3b8ffc:	e59050d0 	ldr	r5, [r0, #208]
  3b9000:	ebff6170 	bl	3915c8 <_Z14GetVideoDriverv>
  3b9004:	e59f1084 	ldr	r1, [pc, #132]	; 3b9090 <_ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues+0xd0>
  3b9008:	e08f1001 	add	r1, pc, r1
  3b900c:	e59000d0 	ldr	r0, [r0, #208]
  3b9010:	eb09f85f 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3b9014:	e2843008 	add	r3, r4, #8	; 0x8
  3b9018:	e3a02000 	mov	r2, #0	; 0x0
  3b901c:	e1a01000 	mov	r1, r0
  3b9020:	e1a00005 	mov	r0, r5
  3b9024:	eb0a0bee 	bl	63bfe4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE15setParameterCvtINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  3b9028:	ebff6166 	bl	3915c8 <_Z14GetVideoDriverv>
  3b902c:	e59050d0 	ldr	r5, [r0, #208]
  3b9030:	ebff6164 	bl	3915c8 <_Z14GetVideoDriverv>
  3b9034:	e59f1058 	ldr	r1, [pc, #88]	; 3b9094 <_ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues+0xd4>
  3b9038:	e08f1001 	add	r1, pc, r1
  3b903c:	e59000d0 	ldr	r0, [r0, #208]
  3b9040:	eb09f853 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3b9044:	e284300c 	add	r3, r4, #12	; 0xc
  3b9048:	e3a02000 	mov	r2, #0	; 0x0
  3b904c:	e1a01000 	mov	r1, r0
  3b9050:	e1a00005 	mov	r0, r5
  3b9054:	eb0a09c3 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b9058:	ebff615a 	bl	3915c8 <_Z14GetVideoDriverv>
  3b905c:	e59050d0 	ldr	r5, [r0, #208]
  3b9060:	ebff6158 	bl	3915c8 <_Z14GetVideoDriverv>
  3b9064:	e59f102c 	ldr	r1, [pc, #44]	; 3b9098 <_ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues+0xd8>
  3b9068:	e08f1001 	add	r1, pc, r1
  3b906c:	e59000d0 	ldr	r0, [r0, #208]
  3b9070:	eb09f847 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3b9074:	e2843010 	add	r3, r4, #16	; 0x10
  3b9078:	e3a02000 	mov	r2, #0	; 0x0
  3b907c:	e1a01000 	mov	r1, r0
  3b9080:	e1a00005 	mov	r0, r5
  3b9084:	e8bd4070 	pop	{r4, r5, r6, lr}
  3b9088:	ea0a09b6 	b	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b908c:	009742d0 	.word	0x009742d0
  3b9090:	009742b0 	.word	0x009742b0
  3b9094:	00974290 	.word	0x00974290
  3b9098:	00974274 	.word	0x00974274
