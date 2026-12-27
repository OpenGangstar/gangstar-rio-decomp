/* _ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE
 * GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>&, boost::intrusive_ptr<glitch::video::ITexture>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27010
 * Address: 0x003a9118  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 27010
 * Status: analysis listing
 */

003a9118 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>:
  3a9118:	e92d4070 	push	{r4, r5, r6, lr}
  3a911c:	e5904000 	ldr	r4, [r0]
  3a9120:	e1a05000 	mov	r5, r0
  3a9124:	e1a06001 	mov	r6, r1
  3a9128:	e3540000 	cmp	r4, #0	; 0x0
  3a912c:	0a000012 	beq	3a917c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x64>
  3a9130:	e5940004 	ldr	r0, [r4, #4]
  3a9134:	e3500000 	cmp	r0, #0	; 0x0
  3a9138:	0a00001b 	beq	3a91ac <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x94>
  3a913c:	e3a02000 	mov	r2, #0	; 0x0
  3a9140:	e3a01002 	mov	r1, #2	; 0x2
  3a9144:	e1a03002 	mov	r3, r2
  3a9148:	eb0e9414 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3a914c:	e30f3fff 	movw	r3, #65535	; 0xffff
  3a9150:	e1500003 	cmp	r0, r3
  3a9154:	e1a04000 	mov	r4, r0
  3a9158:	08bd8070 	popeq	{r4, r5, r6, pc}
  3a915c:	e5950000 	ldr	r0, [r5]
  3a9160:	e3500000 	cmp	r0, #0	; 0x0
  3a9164:	0a00001a 	beq	3a91d4 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xbc>
  3a9168:	e1a01004 	mov	r1, r4
  3a916c:	e1a03006 	mov	r3, r6
  3a9170:	e3a02000 	mov	r2, #0	; 0x0
  3a9174:	e8bd4070 	pop	{r4, r5, r6, lr}
  3a9178:	ea0f66b9 	b	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3a917c:	e59f0078 	ldr	r0, [pc, #120]	; 3a91fc <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xe4>
  3a9180:	e3a010a6 	mov	r1, #166	; 0xa6
  3a9184:	e59f2074 	ldr	r2, [pc, #116]	; 3a9200 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xe8>
  3a9188:	e59f3074 	ldr	r3, [pc, #116]	; 3a9204 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xec>
  3a918c:	e08f0000 	add	r0, pc, r0
  3a9190:	e08f2002 	add	r2, pc, r2
  3a9194:	e08f3003 	add	r3, pc, r3
  3a9198:	ebff2078 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a919c:	e5954000 	ldr	r4, [r5]
  3a91a0:	e5940004 	ldr	r0, [r4, #4]
  3a91a4:	e3500000 	cmp	r0, #0	; 0x0
  3a91a8:	1affffe3 	bne	3a913c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x24>
  3a91ac:	e59f0054 	ldr	r0, [pc, #84]	; 3a9208 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xf0>
  3a91b0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a91b4:	e59f2050 	ldr	r2, [pc, #80]	; 3a920c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xf4>
  3a91b8:	e59f3050 	ldr	r3, [pc, #80]	; 3a9210 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xf8>
  3a91bc:	e08f0000 	add	r0, pc, r0
  3a91c0:	e08f2002 	add	r2, pc, r2
  3a91c4:	e08f3003 	add	r3, pc, r3
  3a91c8:	ebff206c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a91cc:	e5940004 	ldr	r0, [r4, #4]
  3a91d0:	eaffffd9 	b	3a913c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x24>
  3a91d4:	e59f0038 	ldr	r0, [pc, #56]	; 3a9214 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0xfc>
  3a91d8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a91dc:	e59f2034 	ldr	r2, [pc, #52]	; 3a9218 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x100>
  3a91e0:	e59f3034 	ldr	r3, [pc, #52]	; 3a921c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x104>
  3a91e4:	e08f0000 	add	r0, pc, r0
  3a91e8:	e08f2002 	add	r2, pc, r2
  3a91ec:	e08f3003 	add	r3, pc, r3
  3a91f0:	ebff2062 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a91f4:	e5950000 	ldr	r0, [r5]
  3a91f8:	eaffffda 	b	3a9168 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE+0x50>
  3a91fc:	00980c08 	.word	0x00980c08
  3a9200:	00986398 	.word	0x00986398
  3a9204:	00980c3c 	.word	0x00980c3c
  3a9208:	00980bd8 	.word	0x00980bd8
  3a920c:	009863bc 	.word	0x009863bc
  3a9210:	00980c0c 	.word	0x00980c0c
  3a9214:	00980bb0 	.word	0x00980bb0
  3a9218:	00986340 	.word	0x00986340
  3a921c:	00980be4 	.word	0x00980be4
