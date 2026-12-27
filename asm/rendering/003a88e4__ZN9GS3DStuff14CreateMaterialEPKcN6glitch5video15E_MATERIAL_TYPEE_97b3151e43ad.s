/* _ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE
 * GS3DStuff::CreateMaterial(char const*, glitch::video::E_MATERIAL_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13345
 * Address: 0x003a88e4  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 13345
 * Status: analysis listing
 */

003a88e4 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE>:
  3a88e4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3a88e8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3a88ec:	e1a07001 	mov	r7, r1
  3a88f0:	e1a05002 	mov	r5, r2
  3a88f4:	e1a04000 	mov	r4, r0
  3a88f8:	ebffa332 	bl	3915c8 <_Z14GetVideoDriverv>
  3a88fc:	e1a02005 	mov	r2, r5
  3a8900:	e3a03000 	mov	r3, #0	; 0x0
  3a8904:	e28d5004 	add	r5, sp, #4	; 0x4
  3a8908:	e1a06000 	mov	r6, r0
  3a890c:	e1a00004 	mov	r0, r4
  3a8910:	e59610c4 	ldr	r1, [r6, #196]
  3a8914:	eb0ead69 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  3a8918:	e3a03000 	mov	r3, #0	; 0x0
  3a891c:	e59610c8 	ldr	r1, [r6, #200]
  3a8920:	e1a02007 	mov	r2, r7
  3a8924:	e1a00005 	mov	r0, r5
  3a8928:	eb0ebe65 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3a892c:	e59d3004 	ldr	r3, [sp, #4]
  3a8930:	e3530000 	cmp	r3, #0	; 0x0
  3a8934:	0a000011 	beq	3a8980 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x9c>
  3a8938:	e5946000 	ldr	r6, [r4]
  3a893c:	e3560000 	cmp	r6, #0	; 0x0
  3a8940:	0a000013 	beq	3a8994 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0xb0>
  3a8944:	e5960004 	ldr	r0, [r6, #4]
  3a8948:	e3500000 	cmp	r0, #0	; 0x0
  3a894c:	0a00001a 	beq	3a89bc <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0xd8>
  3a8950:	e3a02000 	mov	r2, #0	; 0x0
  3a8954:	e3a01002 	mov	r1, #2	; 0x2
  3a8958:	e1a03002 	mov	r3, r2
  3a895c:	eb0e960f 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3a8960:	e1a06000 	mov	r6, r0
  3a8964:	e5940000 	ldr	r0, [r4]
  3a8968:	e3500000 	cmp	r0, #0	; 0x0
  3a896c:	0a00001c 	beq	3a89e4 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x100>
  3a8970:	e1a01006 	mov	r1, r6
  3a8974:	e3a02000 	mov	r2, #0	; 0x0
  3a8978:	e1a03005 	mov	r3, r5
  3a897c:	eb0f68b8 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3a8980:	e1a00005 	mov	r0, r5
  3a8984:	eb013008 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a8988:	e1a00004 	mov	r0, r4
  3a898c:	e28dd00c 	add	sp, sp, #12	; 0xc
  3a8990:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3a8994:	e59f0070 	ldr	r0, [pc, #112]	; 3a8a0c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x128>
  3a8998:	e3a010a6 	mov	r1, #166	; 0xa6
  3a899c:	e59f206c 	ldr	r2, [pc, #108]	; 3a8a10 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x12c>
  3a89a0:	e59f306c 	ldr	r3, [pc, #108]	; 3a8a14 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x130>
  3a89a4:	e08f0000 	add	r0, pc, r0
  3a89a8:	e08f2002 	add	r2, pc, r2
  3a89ac:	e08f3003 	add	r3, pc, r3
  3a89b0:	ebff2272 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a89b4:	e5946000 	ldr	r6, [r4]
  3a89b8:	eaffffe1 	b	3a8944 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x60>
  3a89bc:	e59f0054 	ldr	r0, [pc, #84]	; 3a8a18 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x134>
  3a89c0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a89c4:	e59f2050 	ldr	r2, [pc, #80]	; 3a8a1c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x138>
  3a89c8:	e59f3050 	ldr	r3, [pc, #80]	; 3a8a20 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x13c>
  3a89cc:	e08f0000 	add	r0, pc, r0
  3a89d0:	e08f2002 	add	r2, pc, r2
  3a89d4:	e08f3003 	add	r3, pc, r3
  3a89d8:	ebff2268 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a89dc:	e5960004 	ldr	r0, [r6, #4]
  3a89e0:	eaffffda 	b	3a8950 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x6c>
  3a89e4:	e59f0038 	ldr	r0, [pc, #56]	; 3a8a24 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x140>
  3a89e8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a89ec:	e59f2034 	ldr	r2, [pc, #52]	; 3a8a28 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x144>
  3a89f0:	e59f3034 	ldr	r3, [pc, #52]	; 3a8a2c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x148>
  3a89f4:	e08f0000 	add	r0, pc, r0
  3a89f8:	e08f2002 	add	r2, pc, r2
  3a89fc:	e08f3003 	add	r3, pc, r3
  3a8a00:	ebff225e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a8a04:	e5940000 	ldr	r0, [r4]
  3a8a08:	eaffffd8 	b	3a8970 <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE+0x8c>
  3a8a0c:	009813f0 	.word	0x009813f0
  3a8a10:	00986b80 	.word	0x00986b80
  3a8a14:	00981424 	.word	0x00981424
  3a8a18:	009813c8 	.word	0x009813c8
  3a8a1c:	00986bac 	.word	0x00986bac
  3a8a20:	009813fc 	.word	0x009813fc
  3a8a24:	009813a0 	.word	0x009813a0
  3a8a28:	00986b30 	.word	0x00986b30
  3a8a2c:	009813d4 	.word	0x009813d4
