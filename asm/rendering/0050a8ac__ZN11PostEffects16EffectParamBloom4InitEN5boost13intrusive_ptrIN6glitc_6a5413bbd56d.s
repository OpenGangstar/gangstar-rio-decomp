/* _ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * PostEffects::EffectParamBloom::Init(boost::intrusive_ptr<glitch::video::CMaterial>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11250
 * Address: 0x0050a8ac  Size: 0x394
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 11250
 * Status: analysis listing
 */

0050a8ac <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  50a8ac:	e92d4030 	push	{r4, r5, lr}
  50a8b0:	e5913000 	ldr	r3, [r1]
  50a8b4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  50a8b8:	e1a04000 	mov	r4, r0
  50a8bc:	e3530000 	cmp	r3, #0	; 0x0
  50a8c0:	e58d3004 	str	r3, [sp, #4]
  50a8c4:	0a000002 	beq	50a8d4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x28>
  50a8c8:	e1a00003 	mov	r0, r3
  50a8cc:	e3a01001 	mov	r1, #1	; 0x1
  50a8d0:	ebf9f0da 	bl	386c40 <__aeabi_uwrite8+0x610>
  50a8d4:	e1a00004 	mov	r0, r4
  50a8d8:	e28d1004 	add	r1, sp, #4	; 0x4
  50a8dc:	ebffffd0 	bl	50a824 <_ZN11PostEffects11EffectParam4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>
  50a8e0:	e59d5004 	ldr	r5, [sp, #4]
  50a8e4:	e3550000 	cmp	r5, #0	; 0x0
  50a8e8:	0a00000b 	beq	50a91c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x70>
  50a8ec:	e5953000 	ldr	r3, [r5]
  50a8f0:	e3530002 	cmp	r3, #2	; 0x2
  50a8f4:	0a000055 	beq	50aa50 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1a4>
  50a8f8:	e1a00005 	mov	r0, r5
  50a8fc:	e3a01001 	mov	r1, #1	; 0x1
  50a900:	ebf9f0dc 	bl	386c78 <__aeabi_uwrite8+0x648>
  50a904:	e3500000 	cmp	r0, #0	; 0x0
  50a908:	1a000003 	bne	50a91c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x70>
  50a90c:	e1a00005 	mov	r0, r5
  50a910:	eb0902ab 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50a914:	e1a00005 	mov	r0, r5
  50a918:	ebfa0751 	bl	38c664 <_ZdlPv>
  50a91c:	e5945004 	ldr	r5, [r4, #4]
  50a920:	e3550000 	cmp	r5, #0	; 0x0
  50a924:	0a00004c 	beq	50aa5c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1b0>
  50a928:	e5950004 	ldr	r0, [r5, #4]
  50a92c:	e3500000 	cmp	r0, #0	; 0x0
  50a930:	0a000055 	beq	50aa8c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x1e0>
  50a934:	e59f1290 	ldr	r1, [pc, #656]	; 50abcc <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x320>
  50a938:	e3a02000 	mov	r2, #0	; 0x0
  50a93c:	e08f1001 	add	r1, pc, r1
  50a940:	eb090f43 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50a944:	e5945004 	ldr	r5, [r4, #4]
  50a948:	eddf7a9b 	flds	s15, [pc, #620]
  50a94c:	edc47a04 	fsts	s15, [r4, #16]
  50a950:	e3550000 	cmp	r5, #0	; 0x0
  50a954:	edc47a02 	fsts	s15, [r4, #8]
  50a958:	edc47a03 	fsts	s15, [r4, #12]
  50a95c:	e1c403b0 	strh	r0, [r4, #48]
  50a960:	0a000053 	beq	50aab4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x208>
  50a964:	e5950004 	ldr	r0, [r5, #4]
  50a968:	e3500000 	cmp	r0, #0	; 0x0
  50a96c:	0a00005c 	beq	50aae4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x238>
  50a970:	e59f1258 	ldr	r1, [pc, #600]	; 50abd0 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x324>
  50a974:	e3a02000 	mov	r2, #0	; 0x0
  50a978:	e08f1001 	add	r1, pc, r1
  50a97c:	eb090f34 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50a980:	eddf7a8e 	flds	s15, [pc, #568]
  50a984:	edc47a05 	fsts	s15, [r4, #20]
  50a988:	eddf7a8d 	flds	s15, [pc, #564]
  50a98c:	edc47a06 	fsts	s15, [r4, #24]
  50a990:	eef67a00 	fconsts	s15, #96
  50a994:	e5945004 	ldr	r5, [r4, #4]
  50a998:	e3550000 	cmp	r5, #0	; 0x0
  50a99c:	edc47a07 	fsts	s15, [r4, #28]
  50a9a0:	e1c403b2 	strh	r0, [r4, #50]
  50a9a4:	0a000058 	beq	50ab0c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x260>
  50a9a8:	e5950004 	ldr	r0, [r5, #4]
  50a9ac:	e3500000 	cmp	r0, #0	; 0x0
  50a9b0:	0a000061 	beq	50ab3c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x290>
  50a9b4:	e59f1218 	ldr	r1, [pc, #536]	; 50abd4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x328>
  50a9b8:	e3a02000 	mov	r2, #0	; 0x0
  50a9bc:	e08f1001 	add	r1, pc, r1
  50a9c0:	eb090f23 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50a9c4:	e5945004 	ldr	r5, [r4, #4]
  50a9c8:	eddf7a7e 	flds	s15, [pc, #504]
  50a9cc:	edc47a0a 	fsts	s15, [r4, #40]
  50a9d0:	e3550000 	cmp	r5, #0	; 0x0
  50a9d4:	edc47a08 	fsts	s15, [r4, #32]
  50a9d8:	edc47a09 	fsts	s15, [r4, #36]
  50a9dc:	e1c403b4 	strh	r0, [r4, #52]
  50a9e0:	0a00005f 	beq	50ab64 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2b8>
  50a9e4:	e5950004 	ldr	r0, [r5, #4]
  50a9e8:	e3500000 	cmp	r0, #0	; 0x0
  50a9ec:	0a000068 	beq	50ab94 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x2e8>
  50a9f0:	e59f11e0 	ldr	r1, [pc, #480]	; 50abd8 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x32c>
  50a9f4:	e3a02000 	mov	r2, #0	; 0x0
  50a9f8:	e08f1001 	add	r1, pc, r1
  50a9fc:	eb090f14 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  50aa00:	e59f31d4 	ldr	r3, [pc, #468]	; 50abdc <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x330>
  50aa04:	e79f3003 	ldr	r3, [pc, r3]
  50aa08:	e1c403b6 	strh	r0, [r4, #54]
  50aa0c:	e5930000 	ldr	r0, [r3]
  50aa10:	e3500000 	cmp	r0, #0	; 0x0
  50aa14:	e58d0000 	str	r0, [sp]
  50aa18:	01a02000 	moveq	r2, r0
  50aa1c:	0a000003 	beq	50aa30 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x184>
  50aa20:	e2800004 	add	r0, r0, #4	; 0x4
  50aa24:	e3a01001 	mov	r1, #1	; 0x1
  50aa28:	ebf9f084 	bl	386c40 <__aeabi_uwrite8+0x610>
  50aa2c:	e59d2000 	ldr	r2, [sp]
  50aa30:	e594302c 	ldr	r3, [r4, #44]
  50aa34:	e28d0008 	add	r0, sp, #8	; 0x8
  50aa38:	e584202c 	str	r2, [r4, #44]
  50aa3c:	e5203008 	str	r3, [r0, #-8]!
  50aa40:	e1a0000d 	mov	r0, sp
  50aa44:	ebfba7d8 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  50aa48:	e28dd00c 	add	sp, sp, #12	; 0xc
  50aa4c:	e8bd8030 	pop	{r4, r5, pc}
  50aa50:	e1a00005 	mov	r0, r5
  50aa54:	eb0908e5 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50aa58:	eaffffa6 	b	50a8f8 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x4c>
  50aa5c:	e59f017c 	ldr	r0, [pc, #380]	; 50abe0 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x334>
  50aa60:	e3a010a6 	mov	r1, #166	; 0xa6
  50aa64:	e59f2178 	ldr	r2, [pc, #376]	; 50abe4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x338>
  50aa68:	e59f3178 	ldr	r3, [pc, #376]	; 50abe8 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x33c>
  50aa6c:	e08f0000 	add	r0, pc, r0
  50aa70:	e08f2002 	add	r2, pc, r2
  50aa74:	e08f3003 	add	r3, pc, r3
  50aa78:	ebf99a40 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50aa7c:	e5945004 	ldr	r5, [r4, #4]
  50aa80:	e5950004 	ldr	r0, [r5, #4]
  50aa84:	e3500000 	cmp	r0, #0	; 0x0
  50aa88:	1affffa9 	bne	50a934 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x88>
  50aa8c:	e59f0158 	ldr	r0, [pc, #344]	; 50abec <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x340>
  50aa90:	e3a010a6 	mov	r1, #166	; 0xa6
  50aa94:	e59f2154 	ldr	r2, [pc, #340]	; 50abf0 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x344>
  50aa98:	e59f3154 	ldr	r3, [pc, #340]	; 50abf4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x348>
  50aa9c:	e08f0000 	add	r0, pc, r0
  50aaa0:	e08f2002 	add	r2, pc, r2
  50aaa4:	e08f3003 	add	r3, pc, r3
  50aaa8:	ebf99a34 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50aaac:	e5950004 	ldr	r0, [r5, #4]
  50aab0:	eaffff9f 	b	50a934 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x88>
  50aab4:	e59f013c 	ldr	r0, [pc, #316]	; 50abf8 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x34c>
  50aab8:	e3a010a6 	mov	r1, #166	; 0xa6
  50aabc:	e59f2138 	ldr	r2, [pc, #312]	; 50abfc <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x350>
  50aac0:	e59f3138 	ldr	r3, [pc, #312]	; 50ac00 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x354>
  50aac4:	e08f0000 	add	r0, pc, r0
  50aac8:	e08f2002 	add	r2, pc, r2
  50aacc:	e08f3003 	add	r3, pc, r3
  50aad0:	ebf99a2a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50aad4:	e5945004 	ldr	r5, [r4, #4]
  50aad8:	e5950004 	ldr	r0, [r5, #4]
  50aadc:	e3500000 	cmp	r0, #0	; 0x0
  50aae0:	1affffa2 	bne	50a970 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xc4>
  50aae4:	e59f0118 	ldr	r0, [pc, #280]	; 50ac04 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x358>
  50aae8:	e3a010a6 	mov	r1, #166	; 0xa6
  50aaec:	e59f2114 	ldr	r2, [pc, #276]	; 50ac08 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x35c>
  50aaf0:	e59f3114 	ldr	r3, [pc, #276]	; 50ac0c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x360>
  50aaf4:	e08f0000 	add	r0, pc, r0
  50aaf8:	e08f2002 	add	r2, pc, r2
  50aafc:	e08f3003 	add	r3, pc, r3
  50ab00:	ebf99a1e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50ab04:	e5950004 	ldr	r0, [r5, #4]
  50ab08:	eaffff98 	b	50a970 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0xc4>
  50ab0c:	e59f00fc 	ldr	r0, [pc, #252]	; 50ac10 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x364>
  50ab10:	e3a010a6 	mov	r1, #166	; 0xa6
  50ab14:	e59f20f8 	ldr	r2, [pc, #248]	; 50ac14 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x368>
  50ab18:	e59f30f8 	ldr	r3, [pc, #248]	; 50ac18 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x36c>
  50ab1c:	e08f0000 	add	r0, pc, r0
  50ab20:	e08f2002 	add	r2, pc, r2
  50ab24:	e08f3003 	add	r3, pc, r3
  50ab28:	ebf99a14 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50ab2c:	e5945004 	ldr	r5, [r4, #4]
  50ab30:	e5950004 	ldr	r0, [r5, #4]
  50ab34:	e3500000 	cmp	r0, #0	; 0x0
  50ab38:	1affff9d 	bne	50a9b4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x108>
  50ab3c:	e59f00d8 	ldr	r0, [pc, #216]	; 50ac1c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x370>
  50ab40:	e3a010a6 	mov	r1, #166	; 0xa6
  50ab44:	e59f20d4 	ldr	r2, [pc, #212]	; 50ac20 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x374>
  50ab48:	e59f30d4 	ldr	r3, [pc, #212]	; 50ac24 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x378>
  50ab4c:	e08f0000 	add	r0, pc, r0
  50ab50:	e08f2002 	add	r2, pc, r2
  50ab54:	e08f3003 	add	r3, pc, r3
  50ab58:	ebf99a08 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50ab5c:	e5950004 	ldr	r0, [r5, #4]
  50ab60:	eaffff93 	b	50a9b4 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x108>
  50ab64:	e59f00bc 	ldr	r0, [pc, #188]	; 50ac28 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x37c>
  50ab68:	e3a010a6 	mov	r1, #166	; 0xa6
  50ab6c:	e59f20b8 	ldr	r2, [pc, #184]	; 50ac2c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x380>
  50ab70:	e59f30b8 	ldr	r3, [pc, #184]	; 50ac30 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x384>
  50ab74:	e08f0000 	add	r0, pc, r0
  50ab78:	e08f2002 	add	r2, pc, r2
  50ab7c:	e08f3003 	add	r3, pc, r3
  50ab80:	ebf999fe 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50ab84:	e5945004 	ldr	r5, [r4, #4]
  50ab88:	e5950004 	ldr	r0, [r5, #4]
  50ab8c:	e3500000 	cmp	r0, #0	; 0x0
  50ab90:	1affff96 	bne	50a9f0 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x144>
  50ab94:	e59f0098 	ldr	r0, [pc, #152]	; 50ac34 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x388>
  50ab98:	e3a010a6 	mov	r1, #166	; 0xa6
  50ab9c:	e59f2094 	ldr	r2, [pc, #148]	; 50ac38 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x38c>
  50aba0:	e59f3094 	ldr	r3, [pc, #148]	; 50ac3c <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x390>
  50aba4:	e08f0000 	add	r0, pc, r0
  50aba8:	e08f2002 	add	r2, pc, r2
  50abac:	e08f3003 	add	r3, pc, r3
  50abb0:	ebf999f2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50abb4:	e5950004 	ldr	r0, [r5, #4]
  50abb8:	eaffff8c 	b	50a9f0 <_ZN11PostEffects16EffectParamBloom4InitEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x144>
  50abbc:	3d4ccccd 	.word	0x3d4ccccd
  50abc0:	3f333333 	.word	0x3f333333
  50abc4:	3f0ccccd 	.word	0x3f0ccccd
  50abc8:	3f4ccccd 	.word	0x3f4ccccd
  50abcc:	00839708 	.word	0x00839708
  50abd0:	008396dc 	.word	0x008396dc
  50abd4:	008396a4 	.word	0x008396a4
  50abd8:	00839674 	.word	0x00839674
  50abdc:	0097b2e8 	.word	0x0097b2e8
  50abe0:	0081f328 	.word	0x0081f328
  50abe4:	0083a10c 	.word	0x0083a10c
  50abe8:	0081f35c 	.word	0x0081f35c
  50abec:	0081f2f8 	.word	0x0081f2f8
  50abf0:	0083a184 	.word	0x0083a184
  50abf4:	0081f32c 	.word	0x0081f32c
  50abf8:	0081f2d0 	.word	0x0081f2d0
  50abfc:	0083a0b4 	.word	0x0083a0b4
  50ac00:	0081f304 	.word	0x0081f304
  50ac04:	0081f2a0 	.word	0x0081f2a0
  50ac08:	0083a12c 	.word	0x0083a12c
  50ac0c:	0081f2d4 	.word	0x0081f2d4
  50ac10:	0081f278 	.word	0x0081f278
  50ac14:	0083a05c 	.word	0x0083a05c
  50ac18:	0081f2ac 	.word	0x0081f2ac
  50ac1c:	0081f248 	.word	0x0081f248
  50ac20:	0083a0d4 	.word	0x0083a0d4
  50ac24:	0081f27c 	.word	0x0081f27c
  50ac28:	0081f220 	.word	0x0081f220
  50ac2c:	0083a004 	.word	0x0083a004
  50ac30:	0081f254 	.word	0x0081f254
  50ac34:	0081f1f0 	.word	0x0081f1f0
  50ac38:	0083a07c 	.word	0x0083a07c
  50ac3c:	0081f224 	.word	0x0081f224
