/* _ZN9Character12updateShaderEv
 * Character::updateShader()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20730
 * Address: 0x005842c4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20730
 * Status: analysis listing
 */

005842c4 <_ZN9Character12updateShaderEv>:
  5842c4:	e92d4010 	push	{r4, lr}
  5842c8:	ebf834be 	bl	3915c8 <_Z14GetVideoDriverv>
  5842cc:	e59040d0 	ldr	r4, [r0, #208]
  5842d0:	ebf834bc 	bl	3915c8 <_Z14GetVideoDriverv>
  5842d4:	e59f1024 	ldr	r1, [pc, #36]	; 584300 <_ZN9Character12updateShaderEv+0x3c>
  5842d8:	e08f1001 	add	r1, pc, r1
  5842dc:	e59000d0 	ldr	r0, [r0, #208]
  5842e0:	eb02cbab 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5842e4:	e59f3018 	ldr	r3, [pc, #24]	; 584304 <_ZN9Character12updateShaderEv+0x40>
  5842e8:	e3a02000 	mov	r2, #0	; 0x0
  5842ec:	e79f3003 	ldr	r3, [pc, r3]
  5842f0:	e1a01000 	mov	r1, r0
  5842f4:	e1a00004 	mov	r0, r4
  5842f8:	e8bd4010 	pop	{r4, lr}
  5842fc:	ea02dd19 	b	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  584300:	007ca5c0 	.word	0x007ca5c0
  584304:	00902e44 	.word	0x00902e44
