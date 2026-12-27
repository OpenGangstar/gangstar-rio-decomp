/* _ZN14CStreamTexture6updateEv
 * CStreamTexture::update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7642
 * Address: 0x0047798c  Size: 0x294
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 7642
 * Status: analysis listing
 */

0047798c <_ZN14CStreamTexture6updateEv>:
  47798c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  477990:	e5904084 	ldr	r4, [r0, #132]
  477994:	e1a06000 	mov	r6, r0
  477998:	e24dd024 	sub	sp, sp, #36	; 0x24
  47799c:	e3540001 	cmp	r4, #1	; 0x1
  4779a0:	13a00000 	movne	r0, #0	; 0x0
  4779a4:	0a000001 	beq	4779b0 <_ZN14CStreamTexture6updateEv+0x24>
  4779a8:	e28dd024 	add	sp, sp, #36	; 0x24
  4779ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4779b0:	e1d638b0 	ldrh	r3, [r6, #128]
  4779b4:	e3530000 	cmp	r3, #0	; 0x0
  4779b8:	1a00008a 	bne	477be8 <_ZN14CStreamTexture6updateEv+0x25c>
  4779bc:	e2863098 	add	r3, r6, #152	; 0x98
  4779c0:	e58d3004 	str	r3, [sp, #4]
  4779c4:	e59d1004 	ldr	r1, [sp, #4]
  4779c8:	e1a04006 	mov	r4, r6
  4779cc:	e2863048 	add	r3, r6, #72	; 0x48
  4779d0:	e58d3008 	str	r3, [sp, #8]
  4779d4:	ebfffeed 	bl	477590 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  4779d8:	e59d0008 	ldr	r0, [sp, #8]
  4779dc:	eb120e18 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  4779e0:	e5b450b0 	ldr	r5, [r4, #176]!
  4779e4:	eb0003d2 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  4779e8:	e59f3224 	ldr	r3, [pc, #548]	; 477c14 <_ZN14CStreamTexture6updateEv+0x288>
  4779ec:	e08f3003 	add	r3, pc, r3
  4779f0:	e58d300c 	str	r3, [sp, #12]
  4779f4:	e59f321c 	ldr	r3, [pc, #540]	; 477c18 <_ZN14CStreamTexture6updateEv+0x28c>
  4779f8:	e08f3003 	add	r3, pc, r3
  4779fc:	e58d3010 	str	r3, [sp, #16]
  477a00:	e59f3214 	ldr	r3, [pc, #532]	; 477c1c <_ZN14CStreamTexture6updateEv+0x290>
  477a04:	e08f3003 	add	r3, pc, r3
  477a08:	e58d3014 	str	r3, [sp, #20]
  477a0c:	e58d0000 	str	r0, [sp]
  477a10:	e1550004 	cmp	r5, r4
  477a14:	0a000045 	beq	477b30 <_ZN14CStreamTexture6updateEv+0x1a4>
  477a18:	e59d0000 	ldr	r0, [sp]
  477a1c:	e5951008 	ldr	r1, [r5, #8]
  477a20:	eb000b3d 	bl	47a71c <_ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE>
  477a24:	e3500000 	cmp	r0, #0	; 0x0
  477a28:	01a0b005 	moveq	fp, r5
  477a2c:	1a000061 	bne	477bb8 <_ZN14CStreamTexture6updateEv+0x22c>
  477a30:	e15b0004 	cmp	fp, r4
  477a34:	e5955000 	ldr	r5, [r5]
  477a38:	0afffff4 	beq	477a10 <_ZN14CStreamTexture6updateEv+0x84>
  477a3c:	e59670b0 	ldr	r7, [r6, #176]
  477a40:	e28bb008 	add	fp, fp, #8	; 0x8
  477a44:	e1540007 	cmp	r4, r7
  477a48:	0afffff0 	beq	477a10 <_ZN14CStreamTexture6updateEv+0x84>
  477a4c:	e5972008 	ldr	r2, [r7, #8]
  477a50:	e1a0a004 	mov	sl, r4
  477a54:	e59b3000 	ldr	r3, [fp]
  477a58:	e5978000 	ldr	r8, [r7]
  477a5c:	e1520003 	cmp	r2, r3
  477a60:	0a000009 	beq	477a8c <_ZN14CStreamTexture6updateEv+0x100>
  477a64:	e1a0700a 	mov	r7, sl
  477a68:	e1540008 	cmp	r4, r8
  477a6c:	0a000023 	beq	477b00 <_ZN14CStreamTexture6updateEv+0x174>
  477a70:	e1a0a007 	mov	sl, r7
  477a74:	e1a07008 	mov	r7, r8
  477a78:	e59b3000 	ldr	r3, [fp]
  477a7c:	e5972008 	ldr	r2, [r7, #8]
  477a80:	e5978000 	ldr	r8, [r7]
  477a84:	e1520003 	cmp	r2, r3
  477a88:	1afffff5 	bne	477a64 <_ZN14CStreamTexture6updateEv+0xd8>
  477a8c:	e5d7200c 	ldrb	r2, [r7, #12]
  477a90:	e5db3004 	ldrb	r3, [fp, #4]
  477a94:	e1520003 	cmp	r2, r3
  477a98:	1afffff1 	bne	477a64 <_ZN14CStreamTexture6updateEv+0xd8>
  477a9c:	e2873008 	add	r3, r7, #8	; 0x8
  477aa0:	e15b0003 	cmp	fp, r3
  477aa4:	0affffef 	beq	477a68 <_ZN14CStreamTexture6updateEv+0xdc>
  477aa8:	e1a00007 	mov	r0, r7
  477aac:	eb1f0e61 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  477ab0:	e5979008 	ldr	r9, [r7, #8]
  477ab4:	e3590000 	cmp	r9, #0	; 0x0
  477ab8:	0a00000b 	beq	477aec <_ZN14CStreamTexture6updateEv+0x160>
  477abc:	e5993000 	ldr	r3, [r9]
  477ac0:	e3530002 	cmp	r3, #2	; 0x2
  477ac4:	0a000044 	beq	477bdc <_ZN14CStreamTexture6updateEv+0x250>
  477ac8:	e1a00009 	mov	r0, r9
  477acc:	e3a01001 	mov	r1, #1	; 0x1
  477ad0:	ebfc3c68 	bl	386c78 <__aeabi_uwrite8+0x648>
  477ad4:	e3500000 	cmp	r0, #0	; 0x0
  477ad8:	1a000003 	bne	477aec <_ZN14CStreamTexture6updateEv+0x160>
  477adc:	e1a00009 	mov	r0, r9
  477ae0:	eb0b4e37 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  477ae4:	e1a00009 	mov	r0, r9
  477ae8:	ebfc52dd 	bl	38c664 <_ZdlPv>
  477aec:	e1a00007 	mov	r0, r7
  477af0:	e1a0700a 	mov	r7, sl
  477af4:	ebfc52da 	bl	38c664 <_ZdlPv>
  477af8:	e1540008 	cmp	r4, r8
  477afc:	1affffdb 	bne	477a70 <_ZN14CStreamTexture6updateEv+0xe4>
  477b00:	e1540007 	cmp	r4, r7
  477b04:	0affffc1 	beq	477a10 <_ZN14CStreamTexture6updateEv+0x84>
  477b08:	e1a00007 	mov	r0, r7
  477b0c:	eb1f0e49 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  477b10:	e5970008 	ldr	r0, [r7, #8]
  477b14:	e3500000 	cmp	r0, #0	; 0x0
  477b18:	0a000000 	beq	477b20 <_ZN14CStreamTexture6updateEv+0x194>
  477b1c:	ebfe9c80 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  477b20:	e1a00007 	mov	r0, r7
  477b24:	ebfc52ce 	bl	38c664 <_ZdlPv>
  477b28:	e1550004 	cmp	r5, r4
  477b2c:	1affffb9 	bne	477a18 <_ZN14CStreamTexture6updateEv+0x8c>
  477b30:	e596709c 	ldr	r7, [r6, #156]
  477b34:	e3570000 	cmp	r7, #0	; 0x0
  477b38:	0a000018 	beq	477ba0 <_ZN14CStreamTexture6updateEv+0x214>
  477b3c:	eb00037c 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  477b40:	e5962090 	ldr	r2, [r6, #144]
  477b44:	e3a04000 	mov	r4, #0	; 0x0
  477b48:	e28d501c 	add	r5, sp, #28	; 0x1c
  477b4c:	e1a01004 	mov	r1, r4
  477b50:	e1a03000 	mov	r3, r0
  477b54:	e1c0add8 	ldrd	sl, [r0, #216]
  477b58:	e1a00005 	mov	r0, r5
  477b5c:	e05a8002 	subs	r8, sl, r2
  477b60:	e2cb9000 	sbc	r9, fp, #0	; 0x0
  477b64:	e1c38df8 	strd	r8, [r3, #216]
  477b68:	e5864090 	str	r4, [r6, #144]
  477b6c:	eb009c3b 	bl	49ec60 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11c0>
  477b70:	e1a01005 	mov	r1, r5
  477b74:	e1a02004 	mov	r2, r4
  477b78:	e1a00007 	mov	r0, r7
  477b7c:	eb0b9aa9 	bl	75e628 <_ZN6glitch5video8ITexture15setAlphaTextureERKN5boost13intrusive_ptrIS1_EEi>
  477b80:	e1a00005 	mov	r0, r5
  477b84:	ebfdf388 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477b88:	e1a01004 	mov	r1, r4
  477b8c:	e286009c 	add	r0, r6, #156	; 0x9c
  477b90:	eb00531a 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  477b94:	e1a01004 	mov	r1, r4
  477b98:	e28600a0 	add	r0, r6, #160	; 0xa0
  477b9c:	eb005317 	bl	48c800 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSEPS3_>
  477ba0:	e59d0008 	ldr	r0, [sp, #8]
  477ba4:	e3e03000 	mvn	r3, #0	; 0x0
  477ba8:	e5863084 	str	r3, [r6, #132]
  477bac:	eb120dac 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  477bb0:	e3a00001 	mov	r0, #1	; 0x1
  477bb4:	eaffff7b 	b	4779a8 <_ZN14CStreamTexture6updateEv+0x1c>
  477bb8:	e5950008 	ldr	r0, [r5, #8]
  477bbc:	e3500000 	cmp	r0, #0	; 0x0
  477bc0:	0a00000c 	beq	477bf8 <_ZN14CStreamTexture6updateEv+0x26c>
  477bc4:	e5d5100c 	ldrb	r1, [r5, #12]
  477bc8:	e3a02000 	mov	r2, #0	; 0x0
  477bcc:	e59d3004 	ldr	r3, [sp, #4]
  477bd0:	e1a0b004 	mov	fp, r4
  477bd4:	eb0c2c22 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  477bd8:	eaffff94 	b	477a30 <_ZN14CStreamTexture6updateEv+0xa4>
  477bdc:	e1a00009 	mov	r0, r9
  477be0:	eb0b5482 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  477be4:	eaffffb7 	b	477ac8 <_ZN14CStreamTexture6updateEv+0x13c>
  477be8:	e286109c 	add	r1, r6, #156	; 0x9c
  477bec:	ebfffe67 	bl	477590 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  477bf0:	e1a00004 	mov	r0, r4
  477bf4:	eaffff6b 	b	4779a8 <_ZN14CStreamTexture6updateEv+0x1c>
  477bf8:	e59d000c 	ldr	r0, [sp, #12]
  477bfc:	e3a010a6 	mov	r1, #166	; 0xa6
  477c00:	e59d2010 	ldr	r2, [sp, #16]
  477c04:	e59d3014 	ldr	r3, [sp, #20]
  477c08:	ebfbe5dc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  477c0c:	e5950008 	ldr	r0, [r5, #8]
  477c10:	eaffffeb 	b	477bc4 <_ZN14CStreamTexture6updateEv+0x238>
  477c14:	008b23a8 	.word	0x008b23a8
  477c18:	008c1d3c 	.word	0x008c1d3c
  477c1c:	008b23cc 	.word	0x008b23cc
