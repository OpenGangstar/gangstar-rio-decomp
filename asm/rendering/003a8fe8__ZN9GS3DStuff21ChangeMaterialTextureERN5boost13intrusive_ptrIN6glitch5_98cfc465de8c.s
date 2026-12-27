/* _ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE
 * GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial>&, glitch::video::ITexture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19359
 * Address: 0x003a8fe8  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 19359
 * Status: analysis listing
 */

003a8fe8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE>:
  3a8fe8:	e92d4070 	push	{r4, r5, r6, lr}
  3a8fec:	e5904000 	ldr	r4, [r0]
  3a8ff0:	e24dd008 	sub	sp, sp, #8	; 0x8
  3a8ff4:	e1a05000 	mov	r5, r0
  3a8ff8:	e3540000 	cmp	r4, #0	; 0x0
  3a8ffc:	e1a06001 	mov	r6, r1
  3a9000:	0a00001b 	beq	3a9074 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x8c>
  3a9004:	e5940004 	ldr	r0, [r4, #4]
  3a9008:	e3500000 	cmp	r0, #0	; 0x0
  3a900c:	0a000024 	beq	3a90a4 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0xbc>
  3a9010:	e3a02000 	mov	r2, #0	; 0x0
  3a9014:	e3a01002 	mov	r1, #2	; 0x2
  3a9018:	e1a03002 	mov	r3, r2
  3a901c:	eb0e945f 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3a9020:	e30f3fff 	movw	r3, #65535	; 0xffff
  3a9024:	e1500003 	cmp	r0, r3
  3a9028:	e1a04000 	mov	r4, r0
  3a902c:	0a00000e 	beq	3a906c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x84>
  3a9030:	e3560000 	cmp	r6, #0	; 0x0
  3a9034:	e58d6004 	str	r6, [sp, #4]
  3a9038:	0a000001 	beq	3a9044 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x5c>
  3a903c:	e2860004 	add	r0, r6, #4	; 0x4
  3a9040:	ebff815c 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3a9044:	e5950000 	ldr	r0, [r5]
  3a9048:	e3500000 	cmp	r0, #0	; 0x0
  3a904c:	0a00001e 	beq	3a90cc <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0xe4>
  3a9050:	e28d5004 	add	r5, sp, #4	; 0x4
  3a9054:	e1a01004 	mov	r1, r4
  3a9058:	e3a02000 	mov	r2, #0	; 0x0
  3a905c:	e1a03005 	mov	r3, r5
  3a9060:	eb0f66ff 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3a9064:	e1a00005 	mov	r0, r5
  3a9068:	eb012e4f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a906c:	e28dd008 	add	sp, sp, #8	; 0x8
  3a9070:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a9074:	e59f0078 	ldr	r0, [pc, #120]	; 3a90f4 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x10c>
  3a9078:	e3a010a6 	mov	r1, #166	; 0xa6
  3a907c:	e59f2074 	ldr	r2, [pc, #116]	; 3a90f8 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x110>
  3a9080:	e59f3074 	ldr	r3, [pc, #116]	; 3a90fc <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x114>
  3a9084:	e08f0000 	add	r0, pc, r0
  3a9088:	e08f2002 	add	r2, pc, r2
  3a908c:	e08f3003 	add	r3, pc, r3
  3a9090:	ebff20ba 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a9094:	e5954000 	ldr	r4, [r5]
  3a9098:	e5940004 	ldr	r0, [r4, #4]
  3a909c:	e3500000 	cmp	r0, #0	; 0x0
  3a90a0:	1affffda 	bne	3a9010 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x28>
  3a90a4:	e59f0054 	ldr	r0, [pc, #84]	; 3a9100 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x118>
  3a90a8:	e3a010a6 	mov	r1, #166	; 0xa6
  3a90ac:	e59f2050 	ldr	r2, [pc, #80]	; 3a9104 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x11c>
  3a90b0:	e59f3050 	ldr	r3, [pc, #80]	; 3a9108 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x120>
  3a90b4:	e08f0000 	add	r0, pc, r0
  3a90b8:	e08f2002 	add	r2, pc, r2
  3a90bc:	e08f3003 	add	r3, pc, r3
  3a90c0:	ebff20ae 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a90c4:	e5940004 	ldr	r0, [r4, #4]
  3a90c8:	eaffffd0 	b	3a9010 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x28>
  3a90cc:	e59f0038 	ldr	r0, [pc, #56]	; 3a910c <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x124>
  3a90d0:	e3a010a6 	mov	r1, #166	; 0xa6
  3a90d4:	e59f2034 	ldr	r2, [pc, #52]	; 3a9110 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x128>
  3a90d8:	e59f3034 	ldr	r3, [pc, #52]	; 3a9114 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x12c>
  3a90dc:	e08f0000 	add	r0, pc, r0
  3a90e0:	e08f2002 	add	r2, pc, r2
  3a90e4:	e08f3003 	add	r3, pc, r3
  3a90e8:	ebff20a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3a90ec:	e5950000 	ldr	r0, [r5]
  3a90f0:	eaffffd6 	b	3a9050 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEPNS3_8ITextureE+0x68>
  3a90f4:	00980d10 	.word	0x00980d10
  3a90f8:	009864a0 	.word	0x009864a0
  3a90fc:	00980d44 	.word	0x00980d44
  3a9100:	00980ce0 	.word	0x00980ce0
  3a9104:	009864c4 	.word	0x009864c4
  3a9108:	00980d14 	.word	0x00980d14
  3a910c:	00980cb8 	.word	0x00980cb8
  3a9110:	00986448 	.word	0x00986448
  3a9114:	00980cec 	.word	0x00980cec
