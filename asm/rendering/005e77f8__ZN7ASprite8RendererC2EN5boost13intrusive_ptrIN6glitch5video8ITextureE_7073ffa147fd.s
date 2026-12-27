/* _ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31663
 * Address: 0x005e77f8  Size: 0x8a4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 31663
 * Status: analysis listing
 */

005e77f8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  5e77f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5e77fc:	e59f581c 	ldr	r5, [pc, #2076]	; 5e8020 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x828>
  5e7800:	e59f381c 	ldr	r3, [pc, #2076]	; 5e8024 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x82c>
  5e7804:	e1a04000 	mov	r4, r0
  5e7808:	e08f5005 	add	r5, pc, r5
  5e780c:	e24dd028 	sub	sp, sp, #40	; 0x28
  5e7810:	e7953003 	ldr	r3, [r5, r3]
  5e7814:	e2833008 	add	r3, r3, #8	; 0x8
  5e7818:	e5803000 	str	r3, [r0]
  5e781c:	e5910000 	ldr	r0, [r1]
  5e7820:	e3500000 	cmp	r0, #0	; 0x0
  5e7824:	e5840004 	str	r0, [r4, #4]
  5e7828:	0a000002 	beq	5e7838 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x40>
  5e782c:	e2800004 	add	r0, r0, #4	; 0x4
  5e7830:	e3a01001 	mov	r1, #1	; 0x1
  5e7834:	ebf67d01 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7838:	e59f37e8 	ldr	r3, [pc, #2024]	; 5e8028 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x830>
  5e783c:	e3a06000 	mov	r6, #0	; 0x0
  5e7840:	e5846008 	str	r6, [r4, #8]
  5e7844:	e5846014 	str	r6, [r4, #20]
  5e7848:	e7953003 	ldr	r3, [r5, r3]
  5e784c:	e5846018 	str	r6, [r4, #24]
  5e7850:	e5834000 	str	r4, [r3]
  5e7854:	ebf6a75b 	bl	3915c8 <_Z14GetVideoDriverv>
  5e7858:	e1a03006 	mov	r3, r6
  5e785c:	e3a02008 	mov	r2, #8	; 0x8
  5e7860:	e1a05000 	mov	r5, r0
  5e7864:	e28d0024 	add	r0, sp, #36	; 0x24
  5e7868:	e59510c4 	ldr	r1, [r5, #196]
  5e786c:	eb05b193 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  5e7870:	e59d7024 	ldr	r7, [sp, #36]
  5e7874:	e1570006 	cmp	r7, r6
  5e7878:	0a000002 	beq	5e7888 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x90>
  5e787c:	e1a00007 	mov	r0, r7
  5e7880:	e3a01001 	mov	r1, #1	; 0x1
  5e7884:	ebf67ced 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7888:	e5946008 	ldr	r6, [r4, #8]
  5e788c:	e5847008 	str	r7, [r4, #8]
  5e7890:	e3560000 	cmp	r6, #0	; 0x0
  5e7894:	0a00000b 	beq	5e78c8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xd0>
  5e7898:	e5963000 	ldr	r3, [r6]
  5e789c:	e3530002 	cmp	r3, #2	; 0x2
  5e78a0:	0a0001b3 	beq	5e7f74 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x77c>
  5e78a4:	e1a00006 	mov	r0, r6
  5e78a8:	e3a01001 	mov	r1, #1	; 0x1
  5e78ac:	ebf67cf1 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e78b0:	e3500000 	cmp	r0, #0	; 0x0
  5e78b4:	1a000003 	bne	5e78c8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xd0>
  5e78b8:	e1a00006 	mov	r0, r6
  5e78bc:	eb058ec0 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5e78c0:	e1a00006 	mov	r0, r6
  5e78c4:	ebf69366 	bl	38c664 <_ZdlPv>
  5e78c8:	e59d6024 	ldr	r6, [sp, #36]
  5e78cc:	e3560000 	cmp	r6, #0	; 0x0
  5e78d0:	0a00000b 	beq	5e7904 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  5e78d4:	e5963000 	ldr	r3, [r6]
  5e78d8:	e3530002 	cmp	r3, #2	; 0x2
  5e78dc:	0a0001a1 	beq	5e7f68 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x770>
  5e78e0:	e1a00006 	mov	r0, r6
  5e78e4:	e3a01001 	mov	r1, #1	; 0x1
  5e78e8:	ebf67ce2 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e78ec:	e3500000 	cmp	r0, #0	; 0x0
  5e78f0:	1a000003 	bne	5e7904 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  5e78f4:	e1a00006 	mov	r0, r6
  5e78f8:	eb058eb1 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5e78fc:	e1a00006 	mov	r0, r6
  5e7900:	ebf69357 	bl	38c664 <_ZdlPv>
  5e7904:	e5956078 	ldr	r6, [r5, #120]
  5e7908:	e1a00005 	mov	r0, r5
  5e790c:	e3a01001 	mov	r1, #1	; 0x1
  5e7910:	e5953000 	ldr	r3, [r5]
  5e7914:	e3a02000 	mov	r2, #0	; 0x0
  5e7918:	e0066001 	and	r6, r6, r1
  5e791c:	e1a0e00f 	mov	lr, pc
  5e7920:	e593f084 	ldr	pc, [r3, #132]
  5e7924:	e5940004 	ldr	r0, [r4, #4]
  5e7928:	e3500000 	cmp	r0, #0	; 0x0
  5e792c:	e58d0020 	str	r0, [sp, #32]
  5e7930:	0a000002 	beq	5e7940 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x148>
  5e7934:	e2800004 	add	r0, r0, #4	; 0x4
  5e7938:	e3a01001 	mov	r1, #1	; 0x1
  5e793c:	ebf67cbf 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7940:	e1a02006 	mov	r2, r6
  5e7944:	e5953000 	ldr	r3, [r5]
  5e7948:	e1a00005 	mov	r0, r5
  5e794c:	e3a01001 	mov	r1, #1	; 0x1
  5e7950:	e1a0e00f 	mov	lr, pc
  5e7954:	e593f084 	ldr	pc, [r3, #132]
  5e7958:	e5946008 	ldr	r6, [r4, #8]
  5e795c:	e3560000 	cmp	r6, #0	; 0x0
  5e7960:	0a000190 	beq	5e7fa8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x7b0>
  5e7964:	e5960004 	ldr	r0, [r6, #4]
  5e7968:	e3500000 	cmp	r0, #0	; 0x0
  5e796c:	0a000197 	beq	5e7fd0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x7d8>
  5e7970:	e3a02000 	mov	r2, #0	; 0x0
  5e7974:	e3a01002 	mov	r1, #2	; 0x2
  5e7978:	e1a03002 	mov	r3, r2
  5e797c:	eb059a07 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  5e7980:	e59d3020 	ldr	r3, [sp, #32]
  5e7984:	e3530000 	cmp	r3, #0	; 0x0
  5e7988:	e1a06000 	mov	r6, r0
  5e798c:	0a000012 	beq	5e79dc <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1e4>
  5e7990:	e5940008 	ldr	r0, [r4, #8]
  5e7994:	e3500000 	cmp	r0, #0	; 0x0
  5e7998:	0a000196 	beq	5e7ff8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x800>
  5e799c:	e28d3020 	add	r3, sp, #32	; 0x20
  5e79a0:	e1a01006 	mov	r1, r6
  5e79a4:	e3a02000 	mov	r2, #0	; 0x0
  5e79a8:	eb066cad 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5e79ac:	e59d3020 	ldr	r3, [sp, #32]
  5e79b0:	e3530000 	cmp	r3, #0	; 0x0
  5e79b4:	0a000161 	beq	5e7f40 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x748>
  5e79b8:	eef77a00 	fconsts	s15, #112
  5e79bc:	ed937a06 	flds	s14, [r3, #24]
  5e79c0:	eeb87ac7 	fsitos	s14, s14
  5e79c4:	ee877a87 	fdivs	s14, s15, s14
  5e79c8:	ed847a03 	fsts	s14, [r4, #12]
  5e79cc:	ed937a07 	flds	s14, [r3, #28]
  5e79d0:	eeb87ac7 	fsitos	s14, s14
  5e79d4:	eec77a87 	fdivs	s15, s15, s14
  5e79d8:	edc47a04 	fsts	s15, [r4, #16]
  5e79dc:	e28d001c 	add	r0, sp, #28	; 0x1c
  5e79e0:	e3a01001 	mov	r1, #1	; 0x1
  5e79e4:	e3a02701 	mov	r2, #262144	; 0x40000
  5e79e8:	eb055dd9 	bl	73f154 <_ZN6glitch5video14CVertexStreams8allocateEhj>
  5e79ec:	e59d601c 	ldr	r6, [sp, #28]
  5e79f0:	e3560000 	cmp	r6, #0	; 0x0
  5e79f4:	0a000002 	beq	5e7a04 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x20c>
  5e79f8:	e1a00006 	mov	r0, r6
  5e79fc:	e3a01001 	mov	r1, #1	; 0x1
  5e7a00:	ebf67c8e 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7a04:	e5947014 	ldr	r7, [r4, #20]
  5e7a08:	e5846014 	str	r6, [r4, #20]
  5e7a0c:	e3570000 	cmp	r7, #0	; 0x0
  5e7a10:	0a000004 	beq	5e7a28 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x230>
  5e7a14:	e1a00007 	mov	r0, r7
  5e7a18:	e3a01001 	mov	r1, #1	; 0x1
  5e7a1c:	ebf67c95 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7a20:	e3500000 	cmp	r0, #0	; 0x0
  5e7a24:	0a0000ea 	beq	5e7dd4 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5dc>
  5e7a28:	e59d601c 	ldr	r6, [sp, #28]
  5e7a2c:	e3560000 	cmp	r6, #0	; 0x0
  5e7a30:	0a000004 	beq	5e7a48 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x250>
  5e7a34:	e1a00006 	mov	r0, r6
  5e7a38:	e3a01001 	mov	r1, #1	; 0x1
  5e7a3c:	ebf67c8d 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7a40:	e3500000 	cmp	r0, #0	; 0x0
  5e7a44:	0a0000dd 	beq	5e7dc0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5c8>
  5e7a48:	e3a0e000 	mov	lr, #0	; 0x0
  5e7a4c:	e3a06001 	mov	r6, #1	; 0x1
  5e7a50:	e595c000 	ldr	ip, [r5]
  5e7a54:	e1a01005 	mov	r1, r5
  5e7a58:	e1a0200e 	mov	r2, lr
  5e7a5c:	e1a03006 	mov	r3, r6
  5e7a60:	e58de000 	str	lr, [sp]
  5e7a64:	e28d0018 	add	r0, sp, #24	; 0x18
  5e7a68:	e58de004 	str	lr, [sp, #4]
  5e7a6c:	e58d6008 	str	r6, [sp, #8]
  5e7a70:	e1a0e00f 	mov	lr, pc
  5e7a74:	e59cf058 	ldr	pc, [ip, #88]
  5e7a78:	e5948014 	ldr	r8, [r4, #20]
  5e7a7c:	e3580000 	cmp	r8, #0	; 0x0
  5e7a80:	0a00013e 	beq	5e7f80 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x788>
  5e7a84:	e59d6018 	ldr	r6, [sp, #24]
  5e7a88:	e3560000 	cmp	r6, #0	; 0x0
  5e7a8c:	02885014 	addeq	r5, r8, #20	; 0x14
  5e7a90:	0a000007 	beq	5e7ab4 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2bc>
  5e7a94:	e2867004 	add	r7, r6, #4	; 0x4
  5e7a98:	e3a01001 	mov	r1, #1	; 0x1
  5e7a9c:	e1a00007 	mov	r0, r7
  5e7aa0:	e2885014 	add	r5, r8, #20	; 0x14
  5e7aa4:	ebf67c65 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7aa8:	e1a00007 	mov	r0, r7
  5e7aac:	e3a01001 	mov	r1, #1	; 0x1
  5e7ab0:	ebf67c62 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7ab4:	e5957000 	ldr	r7, [r5]
  5e7ab8:	e5856000 	str	r6, [r5]
  5e7abc:	e3570000 	cmp	r7, #0	; 0x0
  5e7ac0:	0a000004 	beq	5e7ad8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2e0>
  5e7ac4:	e2870004 	add	r0, r7, #4	; 0x4
  5e7ac8:	e3a01001 	mov	r1, #1	; 0x1
  5e7acc:	ebf67c69 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7ad0:	e3500000 	cmp	r0, #0	; 0x0
  5e7ad4:	0a0000b0 	beq	5e7d9c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5a4>
  5e7ad8:	e3a01000 	mov	r1, #0	; 0x0
  5e7adc:	e3a03018 	mov	r3, #24	; 0x18
  5e7ae0:	e5851004 	str	r1, [r5, #4]
  5e7ae4:	e1a00008 	mov	r0, r8
  5e7ae8:	e1c530be 	strh	r3, [r5, #14]
  5e7aec:	e3a03006 	mov	r3, #6	; 0x6
  5e7af0:	e1c530ba 	strh	r3, [r5, #10]
  5e7af4:	e3a03003 	mov	r3, #3	; 0x3
  5e7af8:	e1c530bc 	strh	r3, [r5, #12]
  5e7afc:	eb056070 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  5e7b00:	e3560000 	cmp	r6, #0	; 0x0
  5e7b04:	0a000004 	beq	5e7b1c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x324>
  5e7b08:	e2860004 	add	r0, r6, #4	; 0x4
  5e7b0c:	e3a01001 	mov	r1, #1	; 0x1
  5e7b10:	ebf67c58 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7b14:	e3500000 	cmp	r0, #0	; 0x0
  5e7b18:	0a0000c7 	beq	5e7e3c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x644>
  5e7b1c:	e5948014 	ldr	r8, [r4, #20]
  5e7b20:	e3580000 	cmp	r8, #0	; 0x0
  5e7b24:	0a0000cf 	beq	5e7e68 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x670>
  5e7b28:	e59d6018 	ldr	r6, [sp, #24]
  5e7b2c:	e3560000 	cmp	r6, #0	; 0x0
  5e7b30:	02885024 	addeq	r5, r8, #36	; 0x24
  5e7b34:	0a000007 	beq	5e7b58 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x360>
  5e7b38:	e2867004 	add	r7, r6, #4	; 0x4
  5e7b3c:	e3a01001 	mov	r1, #1	; 0x1
  5e7b40:	e1a00007 	mov	r0, r7
  5e7b44:	e2885024 	add	r5, r8, #36	; 0x24
  5e7b48:	ebf67c3c 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7b4c:	e1a00007 	mov	r0, r7
  5e7b50:	e3a01001 	mov	r1, #1	; 0x1
  5e7b54:	ebf67c39 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7b58:	e5957000 	ldr	r7, [r5]
  5e7b5c:	e5856000 	str	r6, [r5]
  5e7b60:	e3570000 	cmp	r7, #0	; 0x0
  5e7b64:	0a000004 	beq	5e7b7c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x384>
  5e7b68:	e2870004 	add	r0, r7, #4	; 0x4
  5e7b6c:	e3a01001 	mov	r1, #1	; 0x1
  5e7b70:	ebf67c40 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7b74:	e3500000 	cmp	r0, #0	; 0x0
  5e7b78:	0a00007e 	beq	5e7d78 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x580>
  5e7b7c:	e3a03018 	mov	r3, #24	; 0x18
  5e7b80:	e1a00008 	mov	r0, r8
  5e7b84:	e1c530be 	strh	r3, [r5, #14]
  5e7b88:	e3a01000 	mov	r1, #0	; 0x0
  5e7b8c:	e3a03006 	mov	r3, #6	; 0x6
  5e7b90:	e1c530ba 	strh	r3, [r5, #10]
  5e7b94:	e3a03002 	mov	r3, #2	; 0x2
  5e7b98:	e1c530bc 	strh	r3, [r5, #12]
  5e7b9c:	e3a0300c 	mov	r3, #12	; 0xc
  5e7ba0:	e5853004 	str	r3, [r5, #4]
  5e7ba4:	eb056046 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  5e7ba8:	e3560000 	cmp	r6, #0	; 0x0
  5e7bac:	0a000004 	beq	5e7bc4 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3cc>
  5e7bb0:	e2860004 	add	r0, r6, #4	; 0x4
  5e7bb4:	e3a01001 	mov	r1, #1	; 0x1
  5e7bb8:	ebf67c2e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7bbc:	e3500000 	cmp	r0, #0	; 0x0
  5e7bc0:	0a000088 	beq	5e7de8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x5f0>
  5e7bc4:	e5948014 	ldr	r8, [r4, #20]
  5e7bc8:	e3580000 	cmp	r8, #0	; 0x0
  5e7bcc:	0a000090 	beq	5e7e14 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x61c>
  5e7bd0:	e59d6018 	ldr	r6, [sp, #24]
  5e7bd4:	e3560000 	cmp	r6, #0	; 0x0
  5e7bd8:	02885034 	addeq	r5, r8, #52	; 0x34
  5e7bdc:	0a000007 	beq	5e7c00 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x408>
  5e7be0:	e2867004 	add	r7, r6, #4	; 0x4
  5e7be4:	e3a01001 	mov	r1, #1	; 0x1
  5e7be8:	e1a00007 	mov	r0, r7
  5e7bec:	e2885034 	add	r5, r8, #52	; 0x34
  5e7bf0:	ebf67c12 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7bf4:	e1a00007 	mov	r0, r7
  5e7bf8:	e3a01001 	mov	r1, #1	; 0x1
  5e7bfc:	ebf67c0f 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7c00:	e5957000 	ldr	r7, [r5]
  5e7c04:	e5856000 	str	r6, [r5]
  5e7c08:	e3570000 	cmp	r7, #0	; 0x0
  5e7c0c:	0a000004 	beq	5e7c24 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x42c>
  5e7c10:	e2870004 	add	r0, r7, #4	; 0x4
  5e7c14:	e3a01001 	mov	r1, #1	; 0x1
  5e7c18:	ebf67c16 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7c1c:	e3500000 	cmp	r0, #0	; 0x0
  5e7c20:	0a00004b 	beq	5e7d54 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x55c>
  5e7c24:	e3a03018 	mov	r3, #24	; 0x18
  5e7c28:	e1a00008 	mov	r0, r8
  5e7c2c:	e1c530be 	strh	r3, [r5, #14]
  5e7c30:	e3a01000 	mov	r1, #0	; 0x0
  5e7c34:	e3a03001 	mov	r3, #1	; 0x1
  5e7c38:	e1c530ba 	strh	r3, [r5, #10]
  5e7c3c:	e3a03004 	mov	r3, #4	; 0x4
  5e7c40:	e1c530bc 	strh	r3, [r5, #12]
  5e7c44:	e3a03014 	mov	r3, #20	; 0x14
  5e7c48:	e5853004 	str	r3, [r5, #4]
  5e7c4c:	eb05601c 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  5e7c50:	e3560000 	cmp	r6, #0	; 0x0
  5e7c54:	0a000004 	beq	5e7c6c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x474>
  5e7c58:	e2860004 	add	r0, r6, #4	; 0x4
  5e7c5c:	e3a01001 	mov	r1, #1	; 0x1
  5e7c60:	ebf67c04 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7c64:	e3500000 	cmp	r0, #0	; 0x0
  5e7c68:	0a000091 	beq	5e7eb4 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x6bc>
  5e7c6c:	e5943014 	ldr	r3, [r4, #20]
  5e7c70:	e3530000 	cmp	r3, #0	; 0x0
  5e7c74:	0a000099 	beq	5e7ee0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x6e8>
  5e7c78:	e3a02b01 	mov	r2, #1024	; 0x400
  5e7c7c:	e5832008 	str	r2, [r3, #8]
  5e7c80:	e59d5018 	ldr	r5, [sp, #24]
  5e7c84:	e3550000 	cmp	r5, #0	; 0x0
  5e7c88:	0a0000a2 	beq	5e7f18 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x720>
  5e7c8c:	e595c000 	ldr	ip, [r5]
  5e7c90:	e3a02068 	mov	r2, #104	; 0x68
  5e7c94:	e59f1390 	ldr	r1, [pc, #912]	; 5e802c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x834>
  5e7c98:	e3a03002 	mov	r3, #2	; 0x2
  5e7c9c:	e3a00a06 	mov	r0, #24576	; 0x6000
  5e7ca0:	e08f1001 	add	r1, pc, r1
  5e7ca4:	e59c600c 	ldr	r6, [ip, #12]
  5e7ca8:	ebf6917f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5e7cac:	e3a01a06 	mov	r1, #24576	; 0x6000
  5e7cb0:	e3a03001 	mov	r3, #1	; 0x1
  5e7cb4:	e1a02000 	mov	r2, r0
  5e7cb8:	e1a00005 	mov	r0, r5
  5e7cbc:	e12fff36 	blx	r6
  5e7cc0:	e59d5018 	ldr	r5, [sp, #24]
  5e7cc4:	e3550000 	cmp	r5, #0	; 0x0
  5e7cc8:	0a000004 	beq	5e7ce0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x4e8>
  5e7ccc:	e2850004 	add	r0, r5, #4	; 0x4
  5e7cd0:	e3a01001 	mov	r1, #1	; 0x1
  5e7cd4:	ebf67be7 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7cd8:	e3500000 	cmp	r0, #0	; 0x0
  5e7cdc:	0a00006b 	beq	5e7e90 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x698>
  5e7ce0:	e59d5020 	ldr	r5, [sp, #32]
  5e7ce4:	e3550000 	cmp	r5, #0	; 0x0
  5e7ce8:	0a000008 	beq	5e7d10 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x518>
  5e7cec:	e2850004 	add	r0, r5, #4	; 0x4
  5e7cf0:	e3a01001 	mov	r1, #1	; 0x1
  5e7cf4:	ebf67bdf 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e7cf8:	e3500000 	cmp	r0, #0	; 0x0
  5e7cfc:	1a000006 	bne	5e7d1c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x524>
  5e7d00:	e1a00005 	mov	r0, r5
  5e7d04:	e5953000 	ldr	r3, [r5]
  5e7d08:	e1a0e00f 	mov	lr, pc
  5e7d0c:	e593f004 	ldr	pc, [r3, #4]
  5e7d10:	e1a00004 	mov	r0, r4
  5e7d14:	e28dd028 	add	sp, sp, #40	; 0x28
  5e7d18:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5e7d1c:	e5951004 	ldr	r1, [r5, #4]
  5e7d20:	e3510001 	cmp	r1, #1	; 0x1
  5e7d24:	1afffff9 	bne	5e7d10 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x518>
  5e7d28:	e5950050 	ldr	r0, [r5, #80]
  5e7d2c:	e3500000 	cmp	r0, #0	; 0x0
  5e7d30:	e58d0014 	str	r0, [sp, #20]
  5e7d34:	0a000001 	beq	5e7d40 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x548>
  5e7d38:	e2800004 	add	r0, r0, #4	; 0x4
  5e7d3c:	ebf67bbf 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e7d40:	e1a00005 	mov	r0, r5
  5e7d44:	eb05defd 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5e7d48:	e28d0014 	add	r0, sp, #20	; 0x14
  5e7d4c:	ebf83316 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5e7d50:	eaffffee 	b	5e7d10 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x518>
  5e7d54:	e1a00007 	mov	r0, r7
  5e7d58:	e5973000 	ldr	r3, [r7]
  5e7d5c:	e1a0e00f 	mov	lr, pc
  5e7d60:	e593f008 	ldr	pc, [r3, #8]
  5e7d64:	e1a00007 	mov	r0, r7
  5e7d68:	e5973000 	ldr	r3, [r7]
  5e7d6c:	e1a0e00f 	mov	lr, pc
  5e7d70:	e593f004 	ldr	pc, [r3, #4]
  5e7d74:	eaffffaa 	b	5e7c24 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x42c>
  5e7d78:	e1a00007 	mov	r0, r7
  5e7d7c:	e5973000 	ldr	r3, [r7]
  5e7d80:	e1a0e00f 	mov	lr, pc
  5e7d84:	e593f008 	ldr	pc, [r3, #8]
  5e7d88:	e1a00007 	mov	r0, r7
  5e7d8c:	e5973000 	ldr	r3, [r7]
  5e7d90:	e1a0e00f 	mov	lr, pc
  5e7d94:	e593f004 	ldr	pc, [r3, #4]
  5e7d98:	eaffff77 	b	5e7b7c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x384>
  5e7d9c:	e1a00007 	mov	r0, r7
  5e7da0:	e5973000 	ldr	r3, [r7]
  5e7da4:	e1a0e00f 	mov	lr, pc
  5e7da8:	e593f008 	ldr	pc, [r3, #8]
  5e7dac:	e1a00007 	mov	r0, r7
  5e7db0:	e5973000 	ldr	r3, [r7]
  5e7db4:	e1a0e00f 	mov	lr, pc
  5e7db8:	e593f004 	ldr	pc, [r3, #4]
  5e7dbc:	eaffff45 	b	5e7ad8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2e0>
  5e7dc0:	e1a00006 	mov	r0, r6
  5e7dc4:	eb055c93 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e7dc8:	e1a00006 	mov	r0, r6
  5e7dcc:	ebf69224 	bl	38c664 <_ZdlPv>
  5e7dd0:	eaffff1c 	b	5e7a48 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x250>
  5e7dd4:	e1a00007 	mov	r0, r7
  5e7dd8:	eb055c8e 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  5e7ddc:	e1a00007 	mov	r0, r7
  5e7de0:	ebf6921f 	bl	38c664 <_ZdlPv>
  5e7de4:	eaffff0f 	b	5e7a28 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x230>
  5e7de8:	e1a00006 	mov	r0, r6
  5e7dec:	e5963000 	ldr	r3, [r6]
  5e7df0:	e1a0e00f 	mov	lr, pc
  5e7df4:	e593f008 	ldr	pc, [r3, #8]
  5e7df8:	e1a00006 	mov	r0, r6
  5e7dfc:	e5963000 	ldr	r3, [r6]
  5e7e00:	e1a0e00f 	mov	lr, pc
  5e7e04:	e593f004 	ldr	pc, [r3, #4]
  5e7e08:	e5948014 	ldr	r8, [r4, #20]
  5e7e0c:	e3580000 	cmp	r8, #0	; 0x0
  5e7e10:	1affff6e 	bne	5e7bd0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3d8>
  5e7e14:	e59f0214 	ldr	r0, [pc, #532]	; 5e8030 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x838>
  5e7e18:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7e1c:	e59f2210 	ldr	r2, [pc, #528]	; 5e8034 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x83c>
  5e7e20:	e59f3210 	ldr	r3, [pc, #528]	; 5e8038 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x840>
  5e7e24:	e08f0000 	add	r0, pc, r0
  5e7e28:	e08f2002 	add	r2, pc, r2
  5e7e2c:	e08f3003 	add	r3, pc, r3
  5e7e30:	ebf62552 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7e34:	e5948014 	ldr	r8, [r4, #20]
  5e7e38:	eaffff64 	b	5e7bd0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3d8>
  5e7e3c:	e1a00006 	mov	r0, r6
  5e7e40:	e5963000 	ldr	r3, [r6]
  5e7e44:	e1a0e00f 	mov	lr, pc
  5e7e48:	e593f008 	ldr	pc, [r3, #8]
  5e7e4c:	e1a00006 	mov	r0, r6
  5e7e50:	e5963000 	ldr	r3, [r6]
  5e7e54:	e1a0e00f 	mov	lr, pc
  5e7e58:	e593f004 	ldr	pc, [r3, #4]
  5e7e5c:	e5948014 	ldr	r8, [r4, #20]
  5e7e60:	e3580000 	cmp	r8, #0	; 0x0
  5e7e64:	1affff2f 	bne	5e7b28 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x330>
  5e7e68:	e59f01cc 	ldr	r0, [pc, #460]	; 5e803c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x844>
  5e7e6c:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7e70:	e59f21c8 	ldr	r2, [pc, #456]	; 5e8040 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x848>
  5e7e74:	e59f31c8 	ldr	r3, [pc, #456]	; 5e8044 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x84c>
  5e7e78:	e08f0000 	add	r0, pc, r0
  5e7e7c:	e08f2002 	add	r2, pc, r2
  5e7e80:	e08f3003 	add	r3, pc, r3
  5e7e84:	ebf6253d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7e88:	e5948014 	ldr	r8, [r4, #20]
  5e7e8c:	eaffff25 	b	5e7b28 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x330>
  5e7e90:	e1a00005 	mov	r0, r5
  5e7e94:	e5953000 	ldr	r3, [r5]
  5e7e98:	e1a0e00f 	mov	lr, pc
  5e7e9c:	e593f008 	ldr	pc, [r3, #8]
  5e7ea0:	e1a00005 	mov	r0, r5
  5e7ea4:	e5953000 	ldr	r3, [r5]
  5e7ea8:	e1a0e00f 	mov	lr, pc
  5e7eac:	e593f004 	ldr	pc, [r3, #4]
  5e7eb0:	eaffff8a 	b	5e7ce0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x4e8>
  5e7eb4:	e1a00006 	mov	r0, r6
  5e7eb8:	e5963000 	ldr	r3, [r6]
  5e7ebc:	e1a0e00f 	mov	lr, pc
  5e7ec0:	e593f008 	ldr	pc, [r3, #8]
  5e7ec4:	e5963000 	ldr	r3, [r6]
  5e7ec8:	e1a00006 	mov	r0, r6
  5e7ecc:	e1a0e00f 	mov	lr, pc
  5e7ed0:	e593f004 	ldr	pc, [r3, #4]
  5e7ed4:	e5943014 	ldr	r3, [r4, #20]
  5e7ed8:	e3530000 	cmp	r3, #0	; 0x0
  5e7edc:	1affff65 	bne	5e7c78 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x480>
  5e7ee0:	e59f0160 	ldr	r0, [pc, #352]	; 5e8048 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x850>
  5e7ee4:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7ee8:	e59f215c 	ldr	r2, [pc, #348]	; 5e804c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x854>
  5e7eec:	e59f315c 	ldr	r3, [pc, #348]	; 5e8050 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x858>
  5e7ef0:	e08f0000 	add	r0, pc, r0
  5e7ef4:	e08f2002 	add	r2, pc, r2
  5e7ef8:	e08f3003 	add	r3, pc, r3
  5e7efc:	ebf6251f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7f00:	e5943014 	ldr	r3, [r4, #20]
  5e7f04:	e3a02b01 	mov	r2, #1024	; 0x400
  5e7f08:	e5832008 	str	r2, [r3, #8]
  5e7f0c:	e59d5018 	ldr	r5, [sp, #24]
  5e7f10:	e3550000 	cmp	r5, #0	; 0x0
  5e7f14:	1affff5c 	bne	5e7c8c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x494>
  5e7f18:	e59f0134 	ldr	r0, [pc, #308]	; 5e8054 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x85c>
  5e7f1c:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7f20:	e59f2130 	ldr	r2, [pc, #304]	; 5e8058 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x860>
  5e7f24:	e59f3130 	ldr	r3, [pc, #304]	; 5e805c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x864>
  5e7f28:	e08f0000 	add	r0, pc, r0
  5e7f2c:	e08f2002 	add	r2, pc, r2
  5e7f30:	e08f3003 	add	r3, pc, r3
  5e7f34:	ebf62511 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7f38:	e59d5018 	ldr	r5, [sp, #24]
  5e7f3c:	eaffff52 	b	5e7c8c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x494>
  5e7f40:	e59f0118 	ldr	r0, [pc, #280]	; 5e8060 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x868>
  5e7f44:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7f48:	e59f2114 	ldr	r2, [pc, #276]	; 5e8064 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x86c>
  5e7f4c:	e59f3114 	ldr	r3, [pc, #276]	; 5e8068 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x870>
  5e7f50:	e08f0000 	add	r0, pc, r0
  5e7f54:	e08f2002 	add	r2, pc, r2
  5e7f58:	e08f3003 	add	r3, pc, r3
  5e7f5c:	ebf62507 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7f60:	e59d3020 	ldr	r3, [sp, #32]
  5e7f64:	eafffe93 	b	5e79b8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1c0>
  5e7f68:	e1a00006 	mov	r0, r6
  5e7f6c:	eb05939f 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5e7f70:	eafffe5a 	b	5e78e0 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xe8>
  5e7f74:	e1a00006 	mov	r0, r6
  5e7f78:	eb05939c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5e7f7c:	eafffe48 	b	5e78a4 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xac>
  5e7f80:	e59f00e4 	ldr	r0, [pc, #228]	; 5e806c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x874>
  5e7f84:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7f88:	e59f20e0 	ldr	r2, [pc, #224]	; 5e8070 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x878>
  5e7f8c:	e59f30e0 	ldr	r3, [pc, #224]	; 5e8074 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x87c>
  5e7f90:	e08f0000 	add	r0, pc, r0
  5e7f94:	e08f2002 	add	r2, pc, r2
  5e7f98:	e08f3003 	add	r3, pc, r3
  5e7f9c:	ebf624f7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7fa0:	e5948014 	ldr	r8, [r4, #20]
  5e7fa4:	eafffeb6 	b	5e7a84 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x28c>
  5e7fa8:	e59f00c8 	ldr	r0, [pc, #200]	; 5e8078 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x880>
  5e7fac:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7fb0:	e59f20c4 	ldr	r2, [pc, #196]	; 5e807c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x884>
  5e7fb4:	e59f30c4 	ldr	r3, [pc, #196]	; 5e8080 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x888>
  5e7fb8:	e08f0000 	add	r0, pc, r0
  5e7fbc:	e08f2002 	add	r2, pc, r2
  5e7fc0:	e08f3003 	add	r3, pc, r3
  5e7fc4:	ebf624ed 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7fc8:	e5946008 	ldr	r6, [r4, #8]
  5e7fcc:	eafffe64 	b	5e7964 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x16c>
  5e7fd0:	e59f00ac 	ldr	r0, [pc, #172]	; 5e8084 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x88c>
  5e7fd4:	e3a010a6 	mov	r1, #166	; 0xa6
  5e7fd8:	e59f20a8 	ldr	r2, [pc, #168]	; 5e8088 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x890>
  5e7fdc:	e59f30a8 	ldr	r3, [pc, #168]	; 5e808c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x894>
  5e7fe0:	e08f0000 	add	r0, pc, r0
  5e7fe4:	e08f2002 	add	r2, pc, r2
  5e7fe8:	e08f3003 	add	r3, pc, r3
  5e7fec:	ebf624e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e7ff0:	e5960004 	ldr	r0, [r6, #4]
  5e7ff4:	eafffe5d 	b	5e7970 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x178>
  5e7ff8:	e59f0090 	ldr	r0, [pc, #144]	; 5e8090 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x898>
  5e7ffc:	e3a010a6 	mov	r1, #166	; 0xa6
  5e8000:	e59f208c 	ldr	r2, [pc, #140]	; 5e8094 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x89c>
  5e8004:	e59f308c 	ldr	r3, [pc, #140]	; 5e8098 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x8a0>
  5e8008:	e08f0000 	add	r0, pc, r0
  5e800c:	e08f2002 	add	r2, pc, r2
  5e8010:	e08f3003 	add	r3, pc, r3
  5e8014:	ebf624d9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8018:	e5940008 	ldr	r0, [r4, #8]
  5e801c:	eafffe5e 	b	5e799c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1a4>
  5e8020:	0089dc9c 	.word	0x0089dc9c
  5e8024:	000022d0 	.word	0x000022d0
  5e8028:	000034bc 	.word	0x000034bc
  5e802c:	0076b3e0 	.word	0x0076b3e0
  5e8030:	00741f70 	.word	0x00741f70
  5e8034:	0076b46c 	.word	0x0076b46c
  5e8038:	00741fa4 	.word	0x00741fa4
  5e803c:	00741f1c 	.word	0x00741f1c
  5e8040:	0076b418 	.word	0x0076b418
  5e8044:	00741f50 	.word	0x00741f50
  5e8048:	00741ea4 	.word	0x00741ea4
  5e804c:	0076b3a0 	.word	0x0076b3a0
  5e8050:	00741ed8 	.word	0x00741ed8
  5e8054:	00741e6c 	.word	0x00741e6c
  5e8058:	0076b3c0 	.word	0x0076b3c0
  5e805c:	00741ea0 	.word	0x00741ea0
  5e8060:	00741e44 	.word	0x00741e44
  5e8064:	0076b290 	.word	0x0076b290
  5e8068:	00741e78 	.word	0x00741e78
  5e806c:	00741e04 	.word	0x00741e04
  5e8070:	0076b300 	.word	0x0076b300
  5e8074:	00741e38 	.word	0x00741e38
  5e8078:	00741ddc 	.word	0x00741ddc
  5e807c:	0076b284 	.word	0x0076b284
  5e8080:	00741e10 	.word	0x00741e10
  5e8084:	00741db4 	.word	0x00741db4
  5e8088:	0076b35c 	.word	0x0076b35c
  5e808c:	00741de8 	.word	0x00741de8
  5e8090:	00741d8c 	.word	0x00741d8c
  5e8094:	0076b234 	.word	0x0076b234
  5e8098:	00741dc0 	.word	0x00741dc0
