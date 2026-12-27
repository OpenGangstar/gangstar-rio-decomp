/* _ZN7Vehicle19setShaderTechniquesEb
 * Vehicle::setShaderTechniques(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2775
 * Address: 0x0062bae4  Size: 0x208
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 2775
 * Status: analysis listing
 */

0062bae4 <_ZN7Vehicle19setShaderTechniquesEb>:
  62bae4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  62bae8:	e1a08001 	mov	r8, r1
  62baec:	e3a01000 	mov	r1, #0	; 0x0
  62baf0:	e24dd014 	sub	sp, sp, #20	; 0x14
  62baf4:	e1580001 	cmp	r8, r1
  62baf8:	e5c081ab 	strb	r8, [r0, #427]
  62bafc:	e1a04000 	mov	r4, r0
  62bb00:	13a0a0fa 	movne	sl, #250	; 0xfa
  62bb04:	03a0a006 	moveq	sl, #6	; 0x6
  62bb08:	e1a05001 	mov	r5, r1
  62bb0c:	ebffe5ad 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  62bb10:	e59f31ac 	ldr	r3, [pc, #428]	; 62bcc4 <_ZN7Vehicle19setShaderTechniquesEb+0x1e0>
  62bb14:	e5946024 	ldr	r6, [r4, #36]
  62bb18:	e08f3003 	add	r3, pc, r3
  62bb1c:	e58d3000 	str	r3, [sp]
  62bb20:	e59f31a0 	ldr	r3, [pc, #416]	; 62bcc8 <_ZN7Vehicle19setShaderTechniquesEb+0x1e4>
  62bb24:	e59f91a0 	ldr	r9, [pc, #416]	; 62bccc <_ZN7Vehicle19setShaderTechniquesEb+0x1e8>
  62bb28:	e59fb1a0 	ldr	fp, [pc, #416]	; 62bcd0 <_ZN7Vehicle19setShaderTechniquesEb+0x1ec>
  62bb2c:	e58d3004 	str	r3, [sp, #4]
  62bb30:	e08f9009 	add	r9, pc, r9
  62bb34:	e5963124 	ldr	r3, [r6, #292]
  62bb38:	e08fb00b 	add	fp, pc, fp
  62bb3c:	e59f7190 	ldr	r7, [pc, #400]	; 62bcd4 <_ZN7Vehicle19setShaderTechniquesEb+0x1f0>
  62bb40:	e3530000 	cmp	r3, #0	; 0x0
  62bb44:	e08f7007 	add	r7, pc, r7
  62bb48:	0a00002c 	beq	62bc00 <_ZN7Vehicle19setShaderTechniquesEb+0x11c>
  62bb4c:	e5933010 	ldr	r3, [r3, #16]
  62bb50:	e5933020 	ldr	r3, [r3, #32]
  62bb54:	e5933064 	ldr	r3, [r3, #100]
  62bb58:	e1550003 	cmp	r5, r3
  62bb5c:	aa000032 	bge	62bc2c <_ZN7Vehicle19setShaderTechniquesEb+0x148>
  62bb60:	e5963000 	ldr	r3, [r6]
  62bb64:	e28d000c 	add	r0, sp, #12	; 0xc
  62bb68:	e1a01006 	mov	r1, r6
  62bb6c:	e1a02005 	mov	r2, r5
  62bb70:	e1a0e00f 	mov	lr, pc
  62bb74:	e593f08c 	ldr	pc, [r3, #140]
  62bb78:	e59d400c 	ldr	r4, [sp, #12]
  62bb7c:	e3540000 	cmp	r4, #0	; 0x0
  62bb80:	0a00001a 	beq	62bbf0 <_ZN7Vehicle19setShaderTechniquesEb+0x10c>
  62bb84:	e5943004 	ldr	r3, [r4, #4]
  62bb88:	e3530000 	cmp	r3, #0	; 0x0
  62bb8c:	0a000037 	beq	62bc70 <_ZN7Vehicle19setShaderTechniquesEb+0x18c>
  62bb90:	e5930008 	ldr	r0, [r3, #8]
  62bb94:	e1a01007 	mov	r1, r7
  62bb98:	ebf515d7 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  62bb9c:	e3500000 	cmp	r0, #0	; 0x0
  62bba0:	0a000008 	beq	62bbc8 <_ZN7Vehicle19setShaderTechniquesEb+0xe4>
  62bba4:	e3540000 	cmp	r4, #0	; 0x0
  62bba8:	0a00003b 	beq	62bc9c <_ZN7Vehicle19setShaderTechniquesEb+0x1b8>
  62bbac:	e5d43008 	ldrb	r3, [r4, #8]
  62bbb0:	e35300ff 	cmp	r3, #255	; 0xff
  62bbb4:	0a000003 	beq	62bbc8 <_ZN7Vehicle19setShaderTechniquesEb+0xe4>
  62bbb8:	e3580000 	cmp	r8, #0	; 0x0
  62bbbc:	0a000022 	beq	62bc4c <_ZN7Vehicle19setShaderTechniquesEb+0x168>
  62bbc0:	e3530005 	cmp	r3, #5	; 0x5
  62bbc4:	8a000022 	bhi	62bc54 <_ZN7Vehicle19setShaderTechniquesEb+0x170>
  62bbc8:	e3540000 	cmp	r4, #0	; 0x0
  62bbcc:	0a000007 	beq	62bbf0 <_ZN7Vehicle19setShaderTechniquesEb+0x10c>
  62bbd0:	e5943000 	ldr	r3, [r4]
  62bbd4:	e3530002 	cmp	r3, #2	; 0x2
  62bbd8:	0a000021 	beq	62bc64 <_ZN7Vehicle19setShaderTechniquesEb+0x180>
  62bbdc:	e1a00004 	mov	r0, r4
  62bbe0:	e3a01001 	mov	r1, #1	; 0x1
  62bbe4:	ebf56c23 	bl	386c78 <__aeabi_uwrite8+0x648>
  62bbe8:	e3500000 	cmp	r0, #0	; 0x0
  62bbec:	0a000010 	beq	62bc34 <_ZN7Vehicle19setShaderTechniquesEb+0x150>
  62bbf0:	e2855001 	add	r5, r5, #1	; 0x1
  62bbf4:	e5963124 	ldr	r3, [r6, #292]
  62bbf8:	e3530000 	cmp	r3, #0	; 0x0
  62bbfc:	1affffd2 	bne	62bb4c <_ZN7Vehicle19setShaderTechniquesEb+0x68>
  62bc00:	e59d3000 	ldr	r3, [sp]
  62bc04:	e1a00009 	mov	r0, r9
  62bc08:	e3a010a6 	mov	r1, #166	; 0xa6
  62bc0c:	e1a0200b 	mov	r2, fp
  62bc10:	ebf515da 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62bc14:	e5963124 	ldr	r3, [r6, #292]
  62bc18:	e5933010 	ldr	r3, [r3, #16]
  62bc1c:	e5933020 	ldr	r3, [r3, #32]
  62bc20:	e5933064 	ldr	r3, [r3, #100]
  62bc24:	e1550003 	cmp	r5, r3
  62bc28:	baffffcc 	blt	62bb60 <_ZN7Vehicle19setShaderTechniquesEb+0x7c>
  62bc2c:	e28dd014 	add	sp, sp, #20	; 0x14
  62bc30:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  62bc34:	e1a00004 	mov	r0, r4
  62bc38:	e2855001 	add	r5, r5, #1	; 0x1
  62bc3c:	eb047de0 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  62bc40:	e1a00004 	mov	r0, r4
  62bc44:	ebf58286 	bl	38c664 <_ZdlPv>
  62bc48:	eaffffe9 	b	62bbf4 <_ZN7Vehicle19setShaderTechniquesEb+0x110>
  62bc4c:	e3530005 	cmp	r3, #5	; 0x5
  62bc50:	8affffdc 	bhi	62bbc8 <_ZN7Vehicle19setShaderTechniquesEb+0xe4>
  62bc54:	e08a3003 	add	r3, sl, r3
  62bc58:	e5c43008 	strb	r3, [r4, #8]
  62bc5c:	e59d400c 	ldr	r4, [sp, #12]
  62bc60:	eaffffd8 	b	62bbc8 <_ZN7Vehicle19setShaderTechniquesEb+0xe4>
  62bc64:	e1a00004 	mov	r0, r4
  62bc68:	eb048460 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  62bc6c:	eaffffda 	b	62bbdc <_ZN7Vehicle19setShaderTechniquesEb+0xf8>
  62bc70:	e59f0060 	ldr	r0, [pc, #96]	; 62bcd8 <_ZN7Vehicle19setShaderTechniquesEb+0x1f4>
  62bc74:	e3a010a6 	mov	r1, #166	; 0xa6
  62bc78:	e59f205c 	ldr	r2, [pc, #92]	; 62bcdc <_ZN7Vehicle19setShaderTechniquesEb+0x1f8>
  62bc7c:	e59f305c 	ldr	r3, [pc, #92]	; 62bce0 <_ZN7Vehicle19setShaderTechniquesEb+0x1fc>
  62bc80:	e08f0000 	add	r0, pc, r0
  62bc84:	e08f2002 	add	r2, pc, r2
  62bc88:	e08f3003 	add	r3, pc, r3
  62bc8c:	ebf515bb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62bc90:	e5943004 	ldr	r3, [r4, #4]
  62bc94:	e59d400c 	ldr	r4, [sp, #12]
  62bc98:	eaffffbc 	b	62bb90 <_ZN7Vehicle19setShaderTechniquesEb+0xac>
  62bc9c:	e59d3004 	ldr	r3, [sp, #4]
  62bca0:	e3a010a6 	mov	r1, #166	; 0xa6
  62bca4:	e59f2038 	ldr	r2, [pc, #56]	; 62bce4 <_ZN7Vehicle19setShaderTechniquesEb+0x200>
  62bca8:	e08f0003 	add	r0, pc, r3
  62bcac:	e59f3034 	ldr	r3, [pc, #52]	; 62bce8 <_ZN7Vehicle19setShaderTechniquesEb+0x204>
  62bcb0:	e08f2002 	add	r2, pc, r2
  62bcb4:	e08f3003 	add	r3, pc, r3
  62bcb8:	ebf515b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62bcbc:	e59d400c 	ldr	r4, [sp, #12]
  62bcc0:	eaffffb9 	b	62bbac <_ZN7Vehicle19setShaderTechniquesEb+0xc8>
  62bcc4:	006fe2b8 	.word	0x006fe2b8
  62bcc8:	006fe0ec 	.word	0x006fe0ec
  62bccc:	006fe264 	.word	0x006fe264
  62bcd0:	0072a29c 	.word	0x0072a29c
  62bcd4:	007299a4 	.word	0x007299a4
  62bcd8:	006fe114 	.word	0x006fe114
  62bcdc:	0072a0a0 	.word	0x0072a0a0
  62bce0:	006fe148 	.word	0x006fe148
  62bce4:	0072a0d0 	.word	0x0072a0d0
  62bce8:	006fe11c 	.word	0x006fe11c
