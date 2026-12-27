/* _ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * GSInGameMenu::_zoomMap(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22
 * Address: 0x003c2c48  Size: 0x234
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22
 * Status: analysis listing
 */

003c2c48 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  3c2c48:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3c2c4c:	eddf7a88 	flds	s15, [pc, #544]
  3c2c50:	e3a03001 	mov	r3, #1	; 0x1
  3c2c54:	e5c0307d 	strb	r3, [r0, #125]
  3c2c58:	e24dd014 	sub	sp, sp, #20	; 0x14
  3c2c5c:	e59f3214 	ldr	r3, [pc, #532]	; 3c2e78 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x230>
  3c2c60:	e1a05001 	mov	r5, r1
  3c2c64:	e1a04000 	mov	r4, r0
  3c2c68:	e28d100c 	add	r1, sp, #12	; 0xc
  3c2c6c:	e79f3003 	ldr	r3, [pc, r3]
  3c2c70:	e28d2008 	add	r2, sp, #8	; 0x8
  3c2c74:	edcd7a02 	fsts	s15, [sp, #8]
  3c2c78:	edcd7a03 	fsts	s15, [sp, #12]
  3c2c7c:	e5930000 	ldr	r0, [r3]
  3c2c80:	ebff576b 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  3c2c84:	e5952004 	ldr	r2, [r5, #4]
  3c2c88:	e5953000 	ldr	r3, [r5]
  3c2c8c:	eddd7a02 	flds	s15, [sp, #8]
  3c2c90:	e5d4107c 	ldrb	r1, [r4, #124]
  3c2c94:	e5926008 	ldr	r6, [r2, #8]
  3c2c98:	e5935008 	ldr	r5, [r3, #8]
  3c2c9c:	e3510000 	cmp	r1, #0	; 0x0
  3c2ca0:	e1d630f2 	ldrsh	r3, [r6, #2]
  3c2ca4:	e1d5a0f2 	ldrsh	sl, [r5, #2]
  3c2ca8:	e1d620f0 	ldrsh	r2, [r6]
  3c2cac:	e06a0003 	rsb	r0, sl, r3
  3c2cb0:	ee070a10 	fmsr	s14, r0
  3c2cb4:	eeb87ac7 	fsitos	s14, s14
  3c2cb8:	e1d580f0 	ldrsh	r8, [r5]
  3c2cbc:	e0680002 	rsb	r0, r8, r2
  3c2cc0:	ee060a90 	fmsr	s13, r0
  3c2cc4:	eec77a27 	fdivs	s15, s14, s15
  3c2cc8:	ed9d7a03 	flds	s14, [sp, #12]
  3c2ccc:	eef86ae6 	fsitos	s13, s13
  3c2cd0:	ee867a87 	fdivs	s14, s13, s14
  3c2cd4:	ee677aa7 	fmuls	s15, s15, s15
  3c2cd8:	ee477a07 	fmacs	s15, s14, s14
  3c2cdc:	eefd7ae7 	ftosizs	s15, s15
  3c2ce0:	ee177a90 	fmrs	r7, s15
  3c2ce4:	0a000018 	beq	3c2d4c <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x104>
  3c2ce8:	edc47a24 	fsts	s15, [r4, #144]
  3c2cec:	e1a01005 	mov	r1, r5
  3c2cf0:	e3a02004 	mov	r2, #4	; 0x4
  3c2cf4:	e2840060 	add	r0, r4, #96	; 0x60
  3c2cf8:	ebfeb8ad 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3c2cfc:	e1a01006 	mov	r1, r6
  3c2d00:	e3a02004 	mov	r2, #4	; 0x4
  3c2d04:	e2840064 	add	r0, r4, #100	; 0x64
  3c2d08:	ebfeb8a9 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3c2d0c:	e3a03000 	mov	r3, #0	; 0x0
  3c2d10:	e5c4307c 	strb	r3, [r4, #124]
  3c2d14:	e1d500f2 	ldrsh	r0, [r5, #2]
  3c2d18:	e1d620f2 	ldrsh	r2, [r6, #2]
  3c2d1c:	e1d510f0 	ldrsh	r1, [r5]
  3c2d20:	e1d630f0 	ldrsh	r3, [r6]
  3c2d24:	e0802002 	add	r2, r0, r2
  3c2d28:	e0813003 	add	r3, r1, r3
  3c2d2c:	e0822fa2 	add	r2, r2, r2, lsr #31
  3c2d30:	e7ef20d2 	ubfx	r2, r2, #1, #16
  3c2d34:	e1c428b8 	strh	r2, [r4, #136]
  3c2d38:	e0833fa3 	add	r3, r3, r3, lsr #31
  3c2d3c:	e7ef30d3 	ubfx	r3, r3, #1, #16
  3c2d40:	e1c438b6 	strh	r3, [r4, #134]
  3c2d44:	e28dd014 	add	sp, sp, #20	; 0x14
  3c2d48:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3c2d4c:	e0888002 	add	r8, r8, r2
  3c2d50:	e1d418f6 	ldrsh	r1, [r4, #134]
  3c2d54:	e08aa003 	add	sl, sl, r3
  3c2d58:	e0888fa8 	add	r8, r8, r8, lsr #31
  3c2d5c:	e7ef80d8 	ubfx	r8, r8, #1, #16
  3c2d60:	e08aafaa 	add	sl, sl, sl, lsr #31
  3c2d64:	e7efa0da 	ubfx	sl, sl, #1, #16
  3c2d68:	e6bf3078 	sxth	r3, r8
  3c2d6c:	e1510003 	cmp	r1, r3
  3c2d70:	0a000028 	beq	3c2e18 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x1d0>
  3c2d74:	e3a02001 	mov	r2, #1	; 0x1
  3c2d78:	e1d416f0 	ldrsh	r1, [r4, #96]
  3c2d7c:	e5c4207e 	strb	r2, [r4, #126]
  3c2d80:	e1d520f0 	ldrsh	r2, [r5]
  3c2d84:	e1510002 	cmp	r1, r2
  3c2d88:	0a00002b 	beq	3c2e3c <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x1f4>
  3c2d8c:	e1d416f4 	ldrsh	r1, [r4, #100]
  3c2d90:	e1d620f0 	ldrsh	r2, [r6]
  3c2d94:	e1510002 	cmp	r1, r2
  3c2d98:	0a00002c 	beq	3c2e50 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x208>
  3c2d9c:	e1d428b6 	ldrh	r2, [r4, #134]
  3c2da0:	e6bf1072 	sxth	r1, r2
  3c2da4:	e1530001 	cmp	r3, r1
  3c2da8:	11d438b8 	ldrhne	r3, [r4, #136]
  3c2dac:	0a00002c 	beq	3c2e64 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x21c>
  3c2db0:	e0622008 	rsb	r2, r2, r8
  3c2db4:	e063300a 	rsb	r3, r3, sl
  3c2db8:	e1c4a8b8 	strh	sl, [r4, #136]
  3c2dbc:	e1a00004 	mov	r0, r4
  3c2dc0:	e1c488b6 	strh	r8, [r4, #134]
  3c2dc4:	e1a0100d 	mov	r1, sp
  3c2dc8:	e6bf3073 	sxth	r3, r3
  3c2dcc:	e6bf2072 	sxth	r2, r2
  3c2dd0:	e88d000c 	stm	sp, {r2, r3}
  3c2dd4:	ebfffe6d 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  3c2dd8:	e3a03001 	mov	r3, #1	; 0x1
  3c2ddc:	e5c4307d 	strb	r3, [r4, #125]
  3c2de0:	e5941090 	ldr	r1, [r4, #144]
  3c2de4:	e1510007 	cmp	r1, r7
  3c2de8:	0affffd5 	beq	3c2d44 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xfc>
  3c2dec:	e0571001 	subs	r1, r7, r1
  3c2df0:	e1a00004 	mov	r0, r4
  3c2df4:	13a03001 	movne	r3, #1	; 0x1
  3c2df8:	15c4307e 	strbne	r3, [r4, #126]
  3c2dfc:	ebfffeb7 	bl	3c28e0 <_ZN12GSInGameMenu4zoomEi>
  3c2e00:	e5847090 	str	r7, [r4, #144]
  3c2e04:	e1c4a8b8 	strh	sl, [r4, #136]
  3c2e08:	e1a00004 	mov	r0, r4
  3c2e0c:	e1c488b6 	strh	r8, [r4, #134]
  3c2e10:	eb000019 	bl	3c2e7c <_ZN12GSInGameMenu12_replacementEv>
  3c2e14:	eaffffca 	b	3c2d44 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xfc>
  3c2e18:	e1d428b8 	ldrh	r2, [r4, #136]
  3c2e1c:	e15a0002 	cmp	sl, r2
  3c2e20:	0affffee 	beq	3c2de0 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x198>
  3c2e24:	e3a02001 	mov	r2, #1	; 0x1
  3c2e28:	e1d416f0 	ldrsh	r1, [r4, #96]
  3c2e2c:	e5c4207e 	strb	r2, [r4, #126]
  3c2e30:	e1d520f0 	ldrsh	r2, [r5]
  3c2e34:	e1510002 	cmp	r1, r2
  3c2e38:	1affffd3 	bne	3c2d8c <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x144>
  3c2e3c:	e1d520f2 	ldrsh	r2, [r5, #2]
  3c2e40:	e1d416f2 	ldrsh	r1, [r4, #98]
  3c2e44:	e1510002 	cmp	r1, r2
  3c2e48:	1affffcf 	bne	3c2d8c <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x144>
  3c2e4c:	eaffffe3 	b	3c2de0 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x198>
  3c2e50:	e1d620f2 	ldrsh	r2, [r6, #2]
  3c2e54:	e1d416f6 	ldrsh	r1, [r4, #102]
  3c2e58:	e1510002 	cmp	r1, r2
  3c2e5c:	1affffce 	bne	3c2d9c <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x154>
  3c2e60:	eaffffde 	b	3c2de0 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x198>
  3c2e64:	e1d438b8 	ldrh	r3, [r4, #136]
  3c2e68:	e153000a 	cmp	r3, sl
  3c2e6c:	1affffcf 	bne	3c2db0 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x168>
  3c2e70:	eaffffda 	b	3c2de0 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x198>
  3c2e74:	00000000 	.word	0x00000000
  3c2e78:	00ac7018 	.word	0x00ac7018
