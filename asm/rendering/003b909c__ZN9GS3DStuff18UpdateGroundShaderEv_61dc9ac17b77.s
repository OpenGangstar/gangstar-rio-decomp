/* _ZN9GS3DStuff18UpdateGroundShaderEv
 * GS3DStuff::UpdateGroundShader()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15767
 * Address: 0x003b909c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 15767
 * Status: analysis listing
 */

003b909c <_ZN9GS3DStuff18UpdateGroundShaderEv>:
  3b909c:	e92d4010 	push	{r4, lr}
  3b90a0:	ebff6148 	bl	3915c8 <_Z14GetVideoDriverv>
  3b90a4:	e59040d0 	ldr	r4, [r0, #208]
  3b90a8:	ebff6146 	bl	3915c8 <_Z14GetVideoDriverv>
  3b90ac:	e59f1024 	ldr	r1, [pc, #36]	; 3b90d8 <_ZN9GS3DStuff18UpdateGroundShaderEv+0x3c>
  3b90b0:	e08f1001 	add	r1, pc, r1
  3b90b4:	e59000d0 	ldr	r0, [r0, #208]
  3b90b8:	eb09f835 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3b90bc:	e59f3018 	ldr	r3, [pc, #24]	; 3b90dc <_ZN9GS3DStuff18UpdateGroundShaderEv+0x40>
  3b90c0:	e3a02000 	mov	r2, #0	; 0x0
  3b90c4:	e79f3003 	ldr	r3, [pc, r3]
  3b90c8:	e1a01000 	mov	r1, r0
  3b90cc:	e1a00004 	mov	r0, r4
  3b90d0:	e8bd4010 	pop	{r4, lr}
  3b90d4:	ea0a09a3 	b	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  3b90d8:	00974240 	.word	0x00974240
  3b90dc:	00ad04b8 	.word	0x00ad04b8
