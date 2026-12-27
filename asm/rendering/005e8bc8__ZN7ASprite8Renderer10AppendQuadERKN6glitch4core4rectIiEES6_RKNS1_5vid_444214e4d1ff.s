/* _ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE
 * ASprite::Renderer::AppendQuad(glitch::core::rect<int> const&, glitch::core::rect<int> const&, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30782
 * Address: 0x005e8bc8  Size: 0x398
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 30782
 * Status: analysis listing
 */

005e8bc8 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE>:
  5e8bc8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5e8bcc:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5e8bd0:	ed925a03 	flds	s10, [r2, #12]
  5e8bd4:	ed926a00 	flds	s12, [r2]
  5e8bd8:	edd26a01 	flds	s13, [r2, #4]
  5e8bdc:	edd25a02 	flds	s11, [r2, #8]
  5e8be0:	eeb85ac5 	fsitos	s10, s10
  5e8be4:	e1a07003 	mov	r7, r3
  5e8be8:	e5903014 	ldr	r3, [r0, #20]
  5e8bec:	ed907a03 	flds	s14, [r0, #12]
  5e8bf0:	edd07a04 	flds	s15, [r0, #16]
  5e8bf4:	e1a06000 	mov	r6, r0
  5e8bf8:	e3530000 	cmp	r3, #0	; 0x0
  5e8bfc:	e1a05001 	mov	r5, r1
  5e8c00:	eeb86ac6 	fsitos	s12, s12
  5e8c04:	eef86ae6 	fsitos	s13, s13
  5e8c08:	eef85ae5 	fsitos	s11, s11
  5e8c0c:	ee679a85 	fmuls	s19, s15, s10
  5e8c10:	ee279a25 	fmuls	s18, s14, s11
  5e8c14:	ee268a07 	fmuls	s16, s12, s14
  5e8c18:	ee668aa7 	fmuls	s17, s13, s15
  5e8c1c:	0a0000a2 	beq	5e8eac <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x2e4>
  5e8c20:	e5934014 	ldr	r4, [r3, #20]
  5e8c24:	e3540000 	cmp	r4, #0	; 0x0
  5e8c28:	0a0000ab 	beq	5e8edc <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x314>
  5e8c2c:	e2848004 	add	r8, r4, #4	; 0x4
  5e8c30:	e3a01001 	mov	r1, #1	; 0x1
  5e8c34:	e1a00008 	mov	r0, r8
  5e8c38:	ebf67800 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8c3c:	e1a00008 	mov	r0, r8
  5e8c40:	e3a01001 	mov	r1, #1	; 0x1
  5e8c44:	ebf677fd 	bl	386c40 <__aeabi_uwrite8+0x610>
  5e8c48:	e3a01004 	mov	r1, #4	; 0x4
  5e8c4c:	e3a02000 	mov	r2, #0	; 0x0
  5e8c50:	e3e03000 	mvn	r3, #0	; 0x0
  5e8c54:	e1a00004 	mov	r0, r4
  5e8c58:	eb056149 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  5e8c5c:	e5963018 	ldr	r3, [r6, #24]
  5e8c60:	eddf7ab4 	flds	s15, [pc, #720]
  5e8c64:	e2832006 	add	r2, r3, #6	; 0x6
  5e8c68:	e5862018 	str	r2, [r6, #24]
  5e8c6c:	ed957a03 	flds	s14, [r5, #12]
  5e8c70:	edd56a02 	flds	s13, [r5, #8]
  5e8c74:	eeb87ac7 	fsitos	s14, s14
  5e8c78:	e083a083 	add	sl, r3, r3, lsl #1
  5e8c7c:	eef86ae6 	fsitos	s13, s13
  5e8c80:	ee169a90 	fmrs	r9, s13
  5e8c84:	e080318a 	add	r3, r0, sl, lsl #3
  5e8c88:	e780918a 	str	r9, [r0, sl, lsl #3]
  5e8c8c:	e3500000 	cmp	r0, #0	; 0x0
  5e8c90:	ed837a01 	fsts	s14, [r3, #4]
  5e8c94:	edc37a02 	fsts	s15, [r3, #8]
  5e8c98:	ed839a03 	fsts	s18, [r3, #12]
  5e8c9c:	edc39a04 	fsts	s19, [r3, #16]
  5e8ca0:	e5970000 	ldr	r0, [r7]
  5e8ca4:	e2832018 	add	r2, r3, #24	; 0x18
  5e8ca8:	e2831030 	add	r1, r3, #48	; 0x30
  5e8cac:	e2838048 	add	r8, r3, #72	; 0x48
  5e8cb0:	e2836060 	add	r6, r3, #96	; 0x60
  5e8cb4:	e5830014 	str	r0, [r3, #20]
  5e8cb8:	ed957a01 	flds	s14, [r5, #4]
  5e8cbc:	edd56a02 	flds	s13, [r5, #8]
  5e8cc0:	eeb87ac7 	fsitos	s14, s14
  5e8cc4:	e283c078 	add	ip, r3, #120	; 0x78
  5e8cc8:	eef86ae6 	fsitos	s13, s13
  5e8ccc:	edc36a06 	fsts	s13, [r3, #24]
  5e8cd0:	ed827a01 	fsts	s14, [r2, #4]
  5e8cd4:	ed829a03 	fsts	s18, [r2, #12]
  5e8cd8:	edc27a02 	fsts	s15, [r2, #8]
  5e8cdc:	edc28a04 	fsts	s17, [r2, #16]
  5e8ce0:	e5970000 	ldr	r0, [r7]
  5e8ce4:	e5820014 	str	r0, [r2, #20]
  5e8ce8:	ed957a00 	flds	s14, [r5]
  5e8cec:	edd56a03 	flds	s13, [r5, #12]
  5e8cf0:	eeb87ac7 	fsitos	s14, s14
  5e8cf4:	eef86ae6 	fsitos	s13, s13
  5e8cf8:	ed837a0c 	fsts	s14, [r3, #48]
  5e8cfc:	edc17a02 	fsts	s15, [r1, #8]
  5e8d00:	edc19a04 	fsts	s19, [r1, #16]
  5e8d04:	ed818a03 	fsts	s16, [r1, #12]
  5e8d08:	edc16a01 	fsts	s13, [r1, #4]
  5e8d0c:	e5970000 	ldr	r0, [r7]
  5e8d10:	e5810014 	str	r0, [r1, #20]
  5e8d14:	ed837a12 	fsts	s14, [r3, #72]
  5e8d18:	ed917a01 	flds	s14, [r1, #4]
  5e8d1c:	ed887a01 	fsts	s14, [r8, #4]
  5e8d20:	ed917a02 	flds	s14, [r1, #8]
  5e8d24:	ed887a02 	fsts	s14, [r8, #8]
  5e8d28:	ed917a03 	flds	s14, [r1, #12]
  5e8d2c:	ed887a03 	fsts	s14, [r8, #12]
  5e8d30:	ed917a04 	flds	s14, [r1, #16]
  5e8d34:	e5880014 	str	r0, [r8, #20]
  5e8d38:	ed887a04 	fsts	s14, [r8, #16]
  5e8d3c:	ed937a06 	flds	s14, [r3, #24]
  5e8d40:	ed837a18 	fsts	s14, [r3, #96]
  5e8d44:	ed927a01 	flds	s14, [r2, #4]
  5e8d48:	ed867a01 	fsts	s14, [r6, #4]
  5e8d4c:	ed927a02 	flds	s14, [r2, #8]
  5e8d50:	ed867a02 	fsts	s14, [r6, #8]
  5e8d54:	ed927a03 	flds	s14, [r2, #12]
  5e8d58:	ed867a03 	fsts	s14, [r6, #12]
  5e8d5c:	ed927a04 	flds	s14, [r2, #16]
  5e8d60:	ed867a04 	fsts	s14, [r6, #16]
  5e8d64:	e5922014 	ldr	r2, [r2, #20]
  5e8d68:	e5862014 	str	r2, [r6, #20]
  5e8d6c:	edd56a00 	flds	s13, [r5]
  5e8d70:	ed957a01 	flds	s14, [r5, #4]
  5e8d74:	eef86ae6 	fsitos	s13, s13
  5e8d78:	eeb87ac7 	fsitos	s14, s14
  5e8d7c:	edc36a1e 	fsts	s13, [r3, #120]
  5e8d80:	edcc7a02 	fsts	s15, [ip, #8]
  5e8d84:	ed8c8a03 	fsts	s16, [ip, #12]
  5e8d88:	edcc8a04 	fsts	s17, [ip, #16]
  5e8d8c:	ed8c7a01 	fsts	s14, [ip, #4]
  5e8d90:	e5973000 	ldr	r3, [r7]
  5e8d94:	e58c3014 	str	r3, [ip, #20]
  5e8d98:	0a000009 	beq	5e8dc4 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x1fc>
  5e8d9c:	e3540000 	cmp	r4, #0	; 0x0
  5e8da0:	0a000056 	beq	5e8f00 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x338>
  5e8da4:	e5d4301b 	ldrb	r3, [r4, #27]
  5e8da8:	e203201f 	and	r2, r3, #31	; 0x1f
  5e8dac:	e3520001 	cmp	r2, #1	; 0x1
  5e8db0:	9a000029 	bls	5e8e5c <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x294>
  5e8db4:	e2422001 	sub	r2, r2, #1	; 0x1
  5e8db8:	e3c3301f 	bic	r3, r3, #31	; 0x1f
  5e8dbc:	e1823003 	orr	r3, r2, r3
  5e8dc0:	e5c4301b 	strb	r3, [r4, #27]
  5e8dc4:	e3540000 	cmp	r4, #0	; 0x0
  5e8dc8:	0a00000a 	beq	5e8df8 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x230>
  5e8dcc:	e2845004 	add	r5, r4, #4	; 0x4
  5e8dd0:	e3a01001 	mov	r1, #1	; 0x1
  5e8dd4:	e1a00005 	mov	r0, r5
  5e8dd8:	ebf677a6 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8ddc:	e3500000 	cmp	r0, #0	; 0x0
  5e8de0:	0a00000f 	beq	5e8e24 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x25c>
  5e8de4:	e1a00005 	mov	r0, r5
  5e8de8:	e3a01001 	mov	r1, #1	; 0x1
  5e8dec:	ebf677a1 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8df0:	e3500000 	cmp	r0, #0	; 0x0
  5e8df4:	0a000001 	beq	5e8e00 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x238>
  5e8df8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5e8dfc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5e8e00:	e1a00004 	mov	r0, r4
  5e8e04:	e5943000 	ldr	r3, [r4]
  5e8e08:	e1a0e00f 	mov	lr, pc
  5e8e0c:	e593f008 	ldr	pc, [r3, #8]
  5e8e10:	e1a00004 	mov	r0, r4
  5e8e14:	e5943000 	ldr	r3, [r4]
  5e8e18:	e1a0e00f 	mov	lr, pc
  5e8e1c:	e593f004 	ldr	pc, [r3, #4]
  5e8e20:	eafffff4 	b	5e8df8 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x230>
  5e8e24:	e1a00004 	mov	r0, r4
  5e8e28:	e5943000 	ldr	r3, [r4]
  5e8e2c:	e1a0e00f 	mov	lr, pc
  5e8e30:	e593f008 	ldr	pc, [r3, #8]
  5e8e34:	e5943000 	ldr	r3, [r4]
  5e8e38:	e1a00004 	mov	r0, r4
  5e8e3c:	e1a0e00f 	mov	lr, pc
  5e8e40:	e593f004 	ldr	pc, [r3, #4]
  5e8e44:	e1a00005 	mov	r0, r5
  5e8e48:	e3a01001 	mov	r1, #1	; 0x1
  5e8e4c:	ebf67789 	bl	386c78 <__aeabi_uwrite8+0x648>
  5e8e50:	e3500000 	cmp	r0, #0	; 0x0
  5e8e54:	1affffe7 	bne	5e8df8 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x230>
  5e8e58:	eaffffe8 	b	5e8e00 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x238>
  5e8e5c:	e5d4201a 	ldrb	r2, [r4, #26]
  5e8e60:	e3120040 	tst	r2, #64	; 0x40
  5e8e64:	1a00002e 	bne	5e8f24 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x35c>
  5e8e68:	e1a032a3 	lsr	r3, r3, #5
  5e8e6c:	e3530002 	cmp	r3, #2	; 0x2
  5e8e70:	9a00000a 	bls	5e8ea0 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x2d8>
  5e8e74:	e5d43019 	ldrb	r3, [r4, #25]
  5e8e78:	e3530004 	cmp	r3, #4	; 0x4
  5e8e7c:	0a000007 	beq	5e8ea0 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x2d8>
  5e8e80:	e5941008 	ldr	r1, [r4, #8]
  5e8e84:	e3120010 	tst	r2, #16	; 0x10
  5e8e88:	13a03000 	movne	r3, #0	; 0x0
  5e8e8c:	03a03004 	moveq	r3, #4	; 0x4
  5e8e90:	e3510000 	cmp	r1, #0	; 0x0
  5e8e94:	13822002 	orrne	r2, r2, #2	; 0x2
  5e8e98:	e1833002 	orr	r3, r3, r2
  5e8e9c:	e5c4301a 	strb	r3, [r4, #26]
  5e8ea0:	e3a03000 	mov	r3, #0	; 0x0
  5e8ea4:	e5c4301b 	strb	r3, [r4, #27]
  5e8ea8:	eaffffc5 	b	5e8dc4 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x1fc>
  5e8eac:	e59f0088 	ldr	r0, [pc, #136]	; 5e8f3c <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x374>
  5e8eb0:	e3a010a6 	mov	r1, #166	; 0xa6
  5e8eb4:	e59f2084 	ldr	r2, [pc, #132]	; 5e8f40 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x378>
  5e8eb8:	e59f3084 	ldr	r3, [pc, #132]	; 5e8f44 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x37c>
  5e8ebc:	e08f0000 	add	r0, pc, r0
  5e8ec0:	e08f2002 	add	r2, pc, r2
  5e8ec4:	e08f3003 	add	r3, pc, r3
  5e8ec8:	ebf6212c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8ecc:	e5963014 	ldr	r3, [r6, #20]
  5e8ed0:	e5934014 	ldr	r4, [r3, #20]
  5e8ed4:	e3540000 	cmp	r4, #0	; 0x0
  5e8ed8:	1affff53 	bne	5e8c2c <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x64>
  5e8edc:	e59f0064 	ldr	r0, [pc, #100]	; 5e8f48 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x380>
  5e8ee0:	e3a010a6 	mov	r1, #166	; 0xa6
  5e8ee4:	e59f2060 	ldr	r2, [pc, #96]	; 5e8f4c <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x384>
  5e8ee8:	e59f3060 	ldr	r3, [pc, #96]	; 5e8f50 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x388>
  5e8eec:	e08f0000 	add	r0, pc, r0
  5e8ef0:	e08f2002 	add	r2, pc, r2
  5e8ef4:	e08f3003 	add	r3, pc, r3
  5e8ef8:	ebf62120 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8efc:	eaffff51 	b	5e8c48 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x80>
  5e8f00:	e59f004c 	ldr	r0, [pc, #76]	; 5e8f54 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x38c>
  5e8f04:	e3a010a6 	mov	r1, #166	; 0xa6
  5e8f08:	e59f2048 	ldr	r2, [pc, #72]	; 5e8f58 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x390>
  5e8f0c:	e59f3048 	ldr	r3, [pc, #72]	; 5e8f5c <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x394>
  5e8f10:	e08f0000 	add	r0, pc, r0
  5e8f14:	e08f2002 	add	r2, pc, r2
  5e8f18:	e08f3003 	add	r3, pc, r3
  5e8f1c:	ebf62117 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5e8f20:	eaffff9f 	b	5e8da4 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x1dc>
  5e8f24:	e5943000 	ldr	r3, [r4]
  5e8f28:	e1a00004 	mov	r0, r4
  5e8f2c:	e1a0e00f 	mov	lr, pc
  5e8f30:	e593f01c 	ldr	pc, [r3, #28]
  5e8f34:	eaffffd9 	b	5e8ea0 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x2d8>
  5e8f38:	00000000 	.word	0x00000000
  5e8f3c:	00740ed8 	.word	0x00740ed8
  5e8f40:	0076a3d4 	.word	0x0076a3d4
  5e8f44:	00740f0c 	.word	0x00740f0c
  5e8f48:	00740ea8 	.word	0x00740ea8
  5e8f4c:	0076a3fc 	.word	0x0076a3fc
  5e8f50:	00740edc 	.word	0x00740edc
  5e8f54:	00740e84 	.word	0x00740e84
  5e8f58:	0076a3d8 	.word	0x0076a3d8
  5e8f5c:	00740eb8 	.word	0x00740eb8
