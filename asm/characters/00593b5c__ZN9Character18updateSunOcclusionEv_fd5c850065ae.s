/* _ZN9Character18updateSunOcclusionEv
 * Character::updateSunOcclusion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26395
 * Address: 0x00593b5c  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26395
 * Status: analysis listing
 */

00593b5c <_ZN9Character18updateSunOcclusionEv>:
  593b5c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  593b60:	e24dd008 	sub	sp, sp, #8	; 0x8
  593b64:	e1a04000 	mov	r4, r0
  593b68:	ebf8e078 	bl	3cbd50 <_ZN11LevelObject18updateSunOcclusionEv>
  593b6c:	e5943000 	ldr	r3, [r4]
  593b70:	e58d0004 	str	r0, [sp, #4]
  593b74:	e1a00004 	mov	r0, r4
  593b78:	e1a0e00f 	mov	lr, pc
  593b7c:	e593f164 	ldr	pc, [r3, #356]
  593b80:	e3500000 	cmp	r0, #0	; 0x0
  593b84:	0a000023 	beq	593c18 <_ZN9Character18updateSunOcclusionEv+0xbc>
  593b88:	e5903024 	ldr	r3, [r0, #36]
  593b8c:	e3530000 	cmp	r3, #0	; 0x0
  593b90:	0a000020 	beq	593c18 <_ZN9Character18updateSunOcclusionEv+0xbc>
  593b94:	e1a01003 	mov	r1, r3
  593b98:	e1a0000d 	mov	r0, sp
  593b9c:	e5933000 	ldr	r3, [r3]
  593ba0:	e3a02000 	mov	r2, #0	; 0x0
  593ba4:	e1a0e00f 	mov	lr, pc
  593ba8:	e593f08c 	ldr	pc, [r3, #140]
  593bac:	e59d4000 	ldr	r4, [sp]
  593bb0:	e3540000 	cmp	r4, #0	; 0x0
  593bb4:	11a05004 	movne	r5, r4
  593bb8:	0a00002b 	beq	593c6c <_ZN9Character18updateSunOcclusionEv+0x110>
  593bbc:	e5940004 	ldr	r0, [r4, #4]
  593bc0:	e3500000 	cmp	r0, #0	; 0x0
  593bc4:	0a00001b 	beq	593c38 <_ZN9Character18updateSunOcclusionEv+0xdc>
  593bc8:	e59f10f4 	ldr	r1, [pc, #244]	; 593cc4 <_ZN9Character18updateSunOcclusionEv+0x168>
  593bcc:	e3a02000 	mov	r2, #0	; 0x0
  593bd0:	e08f1001 	add	r1, pc, r1
  593bd4:	eb06ea9e 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  593bd8:	e3a02000 	mov	r2, #0	; 0x0
  593bdc:	e28d3004 	add	r3, sp, #4	; 0x4
  593be0:	e1a01000 	mov	r1, r0
  593be4:	e1a00005 	mov	r0, r5
  593be8:	eb07bb38 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  593bec:	e59d4000 	ldr	r4, [sp]
  593bf0:	e3540000 	cmp	r4, #0	; 0x0
  593bf4:	0a000007 	beq	593c18 <_ZN9Character18updateSunOcclusionEv+0xbc>
  593bf8:	e5943000 	ldr	r3, [r4]
  593bfc:	e3530002 	cmp	r3, #2	; 0x2
  593c00:	0a000016 	beq	593c60 <_ZN9Character18updateSunOcclusionEv+0x104>
  593c04:	e1a00004 	mov	r0, r4
  593c08:	e3a01001 	mov	r1, #1	; 0x1
  593c0c:	ebf7cc19 	bl	386c78 <__aeabi_uwrite8+0x648>
  593c10:	e3500000 	cmp	r0, #0	; 0x0
  593c14:	0a000002 	beq	593c24 <_ZN9Character18updateSunOcclusionEv+0xc8>
  593c18:	e59d0004 	ldr	r0, [sp, #4]
  593c1c:	e28dd008 	add	sp, sp, #8	; 0x8
  593c20:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  593c24:	e1a00004 	mov	r0, r4
  593c28:	eb06dde5 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  593c2c:	e1a00004 	mov	r0, r4
  593c30:	ebf7e28b 	bl	38c664 <_ZdlPv>
  593c34:	eafffff7 	b	593c18 <_ZN9Character18updateSunOcclusionEv+0xbc>
  593c38:	e59f0088 	ldr	r0, [pc, #136]	; 593cc8 <_ZN9Character18updateSunOcclusionEv+0x16c>
  593c3c:	e3a010a6 	mov	r1, #166	; 0xa6
  593c40:	e59f2084 	ldr	r2, [pc, #132]	; 593ccc <_ZN9Character18updateSunOcclusionEv+0x170>
  593c44:	e59f3084 	ldr	r3, [pc, #132]	; 593cd0 <_ZN9Character18updateSunOcclusionEv+0x174>
  593c48:	e08f0000 	add	r0, pc, r0
  593c4c:	e08f2002 	add	r2, pc, r2
  593c50:	e08f3003 	add	r3, pc, r3
  593c54:	ebf775c9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  593c58:	e5940004 	ldr	r0, [r4, #4]
  593c5c:	eaffffd9 	b	593bc8 <_ZN9Character18updateSunOcclusionEv+0x6c>
  593c60:	e1a00004 	mov	r0, r4
  593c64:	eb06e461 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  593c68:	eaffffe5 	b	593c04 <_ZN9Character18updateSunOcclusionEv+0xa8>
  593c6c:	e59f7060 	ldr	r7, [pc, #96]	; 593cd4 <_ZN9Character18updateSunOcclusionEv+0x178>
  593c70:	e3a010a6 	mov	r1, #166	; 0xa6
  593c74:	e59f605c 	ldr	r6, [pc, #92]	; 593cd8 <_ZN9Character18updateSunOcclusionEv+0x17c>
  593c78:	e59f805c 	ldr	r8, [pc, #92]	; 593cdc <_ZN9Character18updateSunOcclusionEv+0x180>
  593c7c:	e08f7007 	add	r7, pc, r7
  593c80:	e08f6006 	add	r6, pc, r6
  593c84:	e1a00007 	mov	r0, r7
  593c88:	e08f8008 	add	r8, pc, r8
  593c8c:	e1a02006 	mov	r2, r6
  593c90:	e1a03008 	mov	r3, r8
  593c94:	ebf775b9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  593c98:	e59d4000 	ldr	r4, [sp]
  593c9c:	e3540000 	cmp	r4, #0	; 0x0
  593ca0:	e1a05004 	mov	r5, r4
  593ca4:	1affffc4 	bne	593bbc <_ZN9Character18updateSunOcclusionEv+0x60>
  593ca8:	e1a00007 	mov	r0, r7
  593cac:	e1a02006 	mov	r2, r6
  593cb0:	e1a03008 	mov	r3, r8
  593cb4:	e3a010a6 	mov	r1, #166	; 0xa6
  593cb8:	ebf775b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  593cbc:	e59d4000 	ldr	r4, [sp]
  593cc0:	eaffffbd 	b	593bbc <_ZN9Character18updateSunOcclusionEv+0x60>
  593cc4:	00799d0c 	.word	0x00799d0c
  593cc8:	0079614c 	.word	0x0079614c
  593ccc:	007bbddc 	.word	0x007bbddc
  593cd0:	00796180 	.word	0x00796180
  593cd4:	00796118 	.word	0x00796118
  593cd8:	007bbd54 	.word	0x007bbd54
  593cdc:	00796148 	.word	0x00796148
