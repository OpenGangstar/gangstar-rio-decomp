/* _ZN7ASprite8RendererD1Ev
 * ASprite::Renderer::~Renderer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15576
 * Address: 0x005e8a70  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 15576
 * Status: analysis listing
 */

005e8a70 <_ZN7ASprite8RendererD1Ev>:
  5e8a70:	e59f311c 	ldr	r3, [pc, #284]	; 5e8b94 <_ZN7ASprite8RendererD1Ev+0x124>
  5e8a74:	e59f111c 	ldr	r1, [pc, #284]	; 5e8b98 <_ZN7ASprite8RendererD1Ev+0x128>
  5e8a78:	e08f3003 	add	r3, pc, r3
  5e8a7c:	e59f2118 	ldr	r2, [pc, #280]	; 5e8b9c <_ZN7ASprite8RendererD1Ev+0x12c>
  5e8a80:	e92d4030 	push	{r4, r5, lr}
  5e8a84:	e7931001 	ldr	r1, [r3, r1]
  5e8a88:	e7932002 	ldr	r2, [r3, r2]
  5e8a8c:	e3a03000 	mov	r3, #0	; 0x0
  5e8a90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5e8a94:	e1a04000 	mov	r4, r0
  5e8a98:	e2822008 	add	r2, r2, #8	; 0x8
  5e8a9c:	e5802000 	str	r2, [r0]
  5e8aa0:	e5813000 	str	r3, [r1]
  5e8aa4:	e5905014 	ldr	r5, [r0, #20]
  5e8aa8:	e1550003 	cmp	r5, r3
  5e8aac:	0a000004 	beq	5e8ac4 <_ZN7ASprite8RendererD1Ev+0x54>
  5e8ab0:	e1a00005 	mov	r0, r5
  5e8ab4:	e3a01001 	mov	r1, #1	; 0x1
  5e8ab8:	ebf6786e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8abc:	e3500000 	cmp	r0, #0	; 0x0
  5e8ac0:	0a00002b 	beq	5e8b74 <_ZN7ASprite8RendererD1Ev+0x104>
  5e8ac4:	e5945008 	ldr	r5, [r4, #8]
  5e8ac8:	e3550000 	cmp	r5, #0	; 0x0
  5e8acc:	0a00000b 	beq	5e8b00 <_ZN7ASprite8RendererD1Ev+0x90>
  5e8ad0:	e5953000 	ldr	r3, [r5]
  5e8ad4:	e3530002 	cmp	r3, #2	; 0x2
  5e8ad8:	0a00002a 	beq	5e8b88 <_ZN7ASprite8RendererD1Ev+0x118>
  5e8adc:	e1a00005 	mov	r0, r5
  5e8ae0:	e3a01001 	mov	r1, #1	; 0x1
  5e8ae4:	ebf67863 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8ae8:	e3500000 	cmp	r0, #0	; 0x0
  5e8aec:	1a000003 	bne	5e8b00 <_ZN7ASprite8RendererD1Ev+0x90>
  5e8af0:	e1a00005 	mov	r0, r5
  5e8af4:	eb058a32 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5e8af8:	e1a00005 	mov	r0, r5
  5e8afc:	ebf68ed8 	bl	38c664 <_ZdlPv>
  5e8b00:	e5945004 	ldr	r5, [r4, #4]
  5e8b04:	e3550000 	cmp	r5, #0	; 0x0
  5e8b08:	0a000008 	beq	5e8b30 <_ZN7ASprite8RendererD1Ev+0xc0>
  5e8b0c:	e2850004 	add	r0, r5, #4	; 0x4
  5e8b10:	e3a01001 	mov	r1, #1	; 0x1
  5e8b14:	ebf67857 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8b18:	e3500000 	cmp	r0, #0	; 0x0
  5e8b1c:	1a000006 	bne	5e8b3c <_ZN7ASprite8RendererD1Ev+0xcc>
  5e8b20:	e1a00005 	mov	r0, r5
  5e8b24:	e5953000 	ldr	r3, [r5]
  5e8b28:	e1a0e00f 	mov	lr, pc
  5e8b2c:	e593f004 	ldr	pc, [r3, #4]
  5e8b30:	e1a00004 	mov	r0, r4
  5e8b34:	e28dd00c 	add	sp, sp, #12	; 0xc
  5e8b38:	e8bd8030 	pop	{r4, r5, pc}
  5e8b3c:	e5951004 	ldr	r1, [r5, #4]
  5e8b40:	e3510001 	cmp	r1, #1	; 0x1
  5e8b44:	1afffff9 	bne	5e8b30 <_ZN7ASprite8RendererD1Ev+0xc0>
  5e8b48:	e5950050 	ldr	r0, [r5, #80]
  5e8b4c:	e3500000 	cmp	r0, #0	; 0x0
  5e8b50:	e58d0004 	str	r0, [sp, #4]
  5e8b54:	0a000001 	beq	5e8b60 <_ZN7ASprite8RendererD1Ev+0xf0>
  5e8b58:	e2800004 	add	r0, r0, #4	; 0x4
  5e8b5c:	ebf67837 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8b60:	e1a00005 	mov	r0, r5
  5e8b64:	eb05db75 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e8b68:	e28d0004 	add	r0, sp, #4	; 0x4
  5e8b6c:	ebf82f8e 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e8b70:	eaffffee 	b	5e8b30 <_ZN7ASprite8RendererD1Ev+0xc0>
  5e8b74:	e1a00005 	mov	r0, r5
  5e8b78:	eb055926 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e8b7c:	e1a00005 	mov	r0, r5
  5e8b80:	ebf68eb7 	bl	38c664 <_ZdlPv>
  5e8b84:	eaffffce 	b	5e8ac4 <_ZN7ASprite8RendererD1Ev+0x54>
  5e8b88:	e1a00005 	mov	r0, r5
  5e8b8c:	eb059097 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5e8b90:	eaffffd1 	b	5e8adc <_ZN7ASprite8RendererD1Ev+0x6c>
  5e8b94:	0089ca2c 	.word	0x0089ca2c
  5e8b98:	000034bc 	.word	0x000034bc
  5e8b9c:	000022d0 	.word	0x000022d0
