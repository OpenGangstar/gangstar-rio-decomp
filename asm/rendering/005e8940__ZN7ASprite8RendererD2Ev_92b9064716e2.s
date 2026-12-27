/* _ZN7ASprite8RendererD2Ev
 * ASprite::Renderer::~Renderer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6849
 * Address: 0x005e8940  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 6849
 * Status: analysis listing
 */

005e8940 <_ZN7ASprite8RendererD2Ev>:
  5e8940:	e59f311c 	ldr	r3, [pc, #284]	; 5e8a64 <_ZN7ASprite8RendererD2Ev+0x124>
  5e8944:	e59f111c 	ldr	r1, [pc, #284]	; 5e8a68 <_ZN7ASprite8RendererD2Ev+0x128>
  5e8948:	e08f3003 	add	r3, pc, r3
  5e894c:	e59f2118 	ldr	r2, [pc, #280]	; 5e8a6c <_ZN7ASprite8RendererD2Ev+0x12c>
  5e8950:	e92d4030 	push	{r4, r5, lr}
  5e8954:	e7931001 	ldr	r1, [r3, r1]
  5e8958:	e7932002 	ldr	r2, [r3, r2]
  5e895c:	e3a03000 	mov	r3, #0	; 0x0
  5e8960:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5e8964:	e1a04000 	mov	r4, r0
  5e8968:	e2822008 	add	r2, r2, #8	; 0x8
  5e896c:	e5802000 	str	r2, [r0]
  5e8970:	e5813000 	str	r3, [r1]
  5e8974:	e5905014 	ldr	r5, [r0, #20]
  5e8978:	e1550003 	cmp	r5, r3
  5e897c:	0a000004 	beq	5e8994 <_ZN7ASprite8RendererD2Ev+0x54>
  5e8980:	e1a00005 	mov	r0, r5
  5e8984:	e3a01001 	mov	r1, #1	; 0x1
  5e8988:	ebf678ba 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e898c:	e3500000 	cmp	r0, #0	; 0x0
  5e8990:	0a00002b 	beq	5e8a44 <_ZN7ASprite8RendererD2Ev+0x104>
  5e8994:	e5945008 	ldr	r5, [r4, #8]
  5e8998:	e3550000 	cmp	r5, #0	; 0x0
  5e899c:	0a00000b 	beq	5e89d0 <_ZN7ASprite8RendererD2Ev+0x90>
  5e89a0:	e5953000 	ldr	r3, [r5]
  5e89a4:	e3530002 	cmp	r3, #2	; 0x2
  5e89a8:	0a00002a 	beq	5e8a58 <_ZN7ASprite8RendererD2Ev+0x118>
  5e89ac:	e1a00005 	mov	r0, r5
  5e89b0:	e3a01001 	mov	r1, #1	; 0x1
  5e89b4:	ebf678af 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e89b8:	e3500000 	cmp	r0, #0	; 0x0
  5e89bc:	1a000003 	bne	5e89d0 <_ZN7ASprite8RendererD2Ev+0x90>
  5e89c0:	e1a00005 	mov	r0, r5
  5e89c4:	eb058a7e 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5e89c8:	e1a00005 	mov	r0, r5
  5e89cc:	ebf68f24 	bl	38c664 <_ZdlPv>
  5e89d0:	e5945004 	ldr	r5, [r4, #4]
  5e89d4:	e3550000 	cmp	r5, #0	; 0x0
  5e89d8:	0a000008 	beq	5e8a00 <_ZN7ASprite8RendererD2Ev+0xc0>
  5e89dc:	e2850004 	add	r0, r5, #4	; 0x4
  5e89e0:	e3a01001 	mov	r1, #1	; 0x1
  5e89e4:	ebf678a3 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e89e8:	e3500000 	cmp	r0, #0	; 0x0
  5e89ec:	1a000006 	bne	5e8a0c <_ZN7ASprite8RendererD2Ev+0xcc>
  5e89f0:	e1a00005 	mov	r0, r5
  5e89f4:	e5953000 	ldr	r3, [r5]
  5e89f8:	e1a0e00f 	mov	lr, pc
  5e89fc:	e593f004 	ldr	pc, [r3, #4]
  5e8a00:	e1a00004 	mov	r0, r4
  5e8a04:	e28dd00c 	add	sp, sp, #12	; 0xc
  5e8a08:	e8bd8030 	pop	{r4, r5, pc}
  5e8a0c:	e5951004 	ldr	r1, [r5, #4]
  5e8a10:	e3510001 	cmp	r1, #1	; 0x1
  5e8a14:	1afffff9 	bne	5e8a00 <_ZN7ASprite8RendererD2Ev+0xc0>
  5e8a18:	e5950050 	ldr	r0, [r5, #80]
  5e8a1c:	e3500000 	cmp	r0, #0	; 0x0
  5e8a20:	e58d0004 	str	r0, [sp, #4]
  5e8a24:	0a000001 	beq	5e8a30 <_ZN7ASprite8RendererD2Ev+0xf0>
  5e8a28:	e2800004 	add	r0, r0, #4	; 0x4
  5e8a2c:	ebf67883 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8a30:	e1a00005 	mov	r0, r5
  5e8a34:	eb05dbc1 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e8a38:	e28d0004 	add	r0, sp, #4	; 0x4
  5e8a3c:	ebf82fda 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e8a40:	eaffffee 	b	5e8a00 <_ZN7ASprite8RendererD2Ev+0xc0>
  5e8a44:	e1a00005 	mov	r0, r5
  5e8a48:	eb055972 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e8a4c:	e1a00005 	mov	r0, r5
  5e8a50:	ebf68f03 	bl	38c664 <_ZdlPv>
  5e8a54:	eaffffce 	b	5e8994 <_ZN7ASprite8RendererD2Ev+0x54>
  5e8a58:	e1a00005 	mov	r0, r5
  5e8a5c:	eb0590e3 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5e8a60:	eaffffd1 	b	5e89ac <_ZN7ASprite8RendererD2Ev+0x6c>
  5e8a64:	0089cb5c 	.word	0x0089cb5c
  5e8a68:	000034bc 	.word	0x000034bc
  5e8a6c:	000022d0 	.word	0x000022d0
