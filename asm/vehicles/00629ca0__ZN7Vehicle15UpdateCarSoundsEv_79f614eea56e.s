/* _ZN7Vehicle15UpdateCarSoundsEv
 * Vehicle::UpdateCarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8530
 * Address: 0x00629ca0  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8530
 * Status: analysis listing
 */

00629ca0 <_ZN7Vehicle15UpdateCarSoundsEv>:
  629ca0:	e92d4010 	push	{r4, lr}
  629ca4:	e590357c 	ldr	r3, [r0, #1404]
  629ca8:	e1a04000 	mov	r4, r0
  629cac:	e3530000 	cmp	r3, #0	; 0x0
  629cb0:	08bd8010 	popeq	{r4, pc}
  629cb4:	e5903580 	ldr	r3, [r0, #1408]
  629cb8:	e3530000 	cmp	r3, #0	; 0x0
  629cbc:	08bd8010 	popeq	{r4, pc}
  629cc0:	e5902590 	ldr	r2, [r0, #1424]
  629cc4:	e5832000 	str	r2, [r3]
  629cc8:	e5903590 	ldr	r3, [r0, #1424]
  629ccc:	e3530002 	cmp	r3, #2	; 0x2
  629cd0:	0a000005 	beq	629cec <_ZN7Vehicle15UpdateCarSoundsEv+0x4c>
  629cd4:	e3530000 	cmp	r3, #0	; 0x0
  629cd8:	18bd8010 	popne	{r4, pc}
  629cdc:	e5901580 	ldr	r1, [r0, #1408]
  629ce0:	e590057c 	ldr	r0, [r0, #1404]
  629ce4:	e8bd4010 	pop	{r4, lr}
  629ce8:	eafc3b90 	b	538b30 <_ZN9CarSounds6UpdateEP18CSUpdateParameters>
  629cec:	e5d03350 	ldrb	r3, [r0, #848]
  629cf0:	e3530000 	cmp	r3, #0	; 0x0
  629cf4:	1a000037 	bne	629dd8 <_ZN7Vehicle15UpdateCarSoundsEv+0x138>
  629cf8:	e2801e5a 	add	r1, r0, #1440	; 0x5a0
  629cfc:	e2802e5a 	add	r2, r0, #1440	; 0x5a0
  629d00:	e2811004 	add	r1, r1, #4	; 0x4
  629d04:	e2822008 	add	r2, r2, #8	; 0x8
  629d08:	edd16a00 	flds	s13, [r1]
  629d0c:	ed927a00 	flds	s14, [r2]
  629d10:	ee867a87 	fdivs	s14, s13, s14
  629d14:	e590359c 	ldr	r3, [r0, #1436]
  629d18:	ee073a90 	fmsr	s15, r3
  629d1c:	e5903580 	ldr	r3, [r0, #1408]
  629d20:	e5902598 	ldr	r2, [r0, #1432]
  629d24:	eef87ae7 	fsitos	s15, s15
  629d28:	ee677a27 	fmuls	s15, s14, s15
  629d2c:	eefd7ae7 	ftosizs	s15, s15
  629d30:	ee171a90 	fmrs	r1, s15
  629d34:	e0812002 	add	r2, r1, r2
  629d38:	e5832008 	str	r2, [r3, #8]
  629d3c:	e5943580 	ldr	r3, [r4, #1408]
  629d40:	e5d42594 	ldrb	r2, [r4, #1428]
  629d44:	e5c32004 	strb	r2, [r3, #4]
  629d48:	e5943530 	ldr	r3, [r4, #1328]
  629d4c:	e3730001 	cmn	r3, #1	; 0x1
  629d50:	15942580 	ldrne	r2, [r4, #1408]
  629d54:	1582300c 	strne	r3, [r2, #12]
  629d58:	e59435b4 	ldr	r3, [r4, #1460]
  629d5c:	e3530000 	cmp	r3, #0	; 0x0
  629d60:	1a000022 	bne	629df0 <_ZN7Vehicle15UpdateCarSoundsEv+0x150>
  629d64:	e5d43350 	ldrb	r3, [r4, #848]
  629d68:	e3530000 	cmp	r3, #0	; 0x0
  629d6c:	1a00001f 	bne	629df0 <_ZN7Vehicle15UpdateCarSoundsEv+0x150>
  629d70:	e5942530 	ldr	r2, [r4, #1328]
  629d74:	ee072a90 	fmsr	s15, r2
  629d78:	eef87ae7 	fsitos	s15, s15
  629d7c:	e2843e5b 	add	r3, r4, #1456	; 0x5b0
  629d80:	e2833008 	add	r3, r3, #8	; 0x8
  629d84:	ed937a00 	flds	s14, [r3]
  629d88:	eeb47a67 	fcmps	s14, s15
  629d8c:	eef1fa10 	fmstat
  629d90:	0a00004a 	beq	629ec0 <_ZN7Vehicle15UpdateCarSoundsEv+0x220>
  629d94:	e5943580 	ldr	r3, [r4, #1408]
  629d98:	e3a02000 	mov	r2, #0	; 0x0
  629d9c:	e5832020 	str	r2, [r3, #32]
  629da0:	e5942580 	ldr	r2, [r4, #1408]
  629da4:	e59415b0 	ldr	r1, [r4, #1456]
  629da8:	e5923020 	ldr	r3, [r2, #32]
  629dac:	e1510003 	cmp	r1, r3
  629db0:	0a000012 	beq	629e00 <_ZN7Vehicle15UpdateCarSoundsEv+0x160>
  629db4:	e59414e8 	ldr	r1, [r4, #1256]
  629db8:	e59f3160 	ldr	r3, [pc, #352]	; 629f20 <_ZN7Vehicle15UpdateCarSoundsEv+0x280>
  629dbc:	e1a00281 	lsl	r0, r1, #5
  629dc0:	e08f3003 	add	r3, pc, r3
  629dc4:	e0401101 	sub	r1, r0, r1, lsl #2
  629dc8:	e0833001 	add	r3, r3, r1
  629dcc:	e5933004 	ldr	r3, [r3, #4]
  629dd0:	e58435b4 	str	r3, [r4, #1460]
  629dd4:	ea000009 	b	629e00 <_ZN7Vehicle15UpdateCarSoundsEv+0x160>
  629dd8:	e5903580 	ldr	r3, [r0, #1408]
  629ddc:	e5902584 	ldr	r2, [r0, #1412]
  629de0:	e5832008 	str	r2, [r3, #8]
  629de4:	e3a03001 	mov	r3, #1	; 0x1
  629de8:	e58035b0 	str	r3, [r0, #1456]
  629dec:	eaffffd2 	b	629d3c <_ZN7Vehicle15UpdateCarSoundsEv+0x9c>
  629df0:	e59425b0 	ldr	r2, [r4, #1456]
  629df4:	e5943580 	ldr	r3, [r4, #1408]
  629df8:	e5832020 	str	r2, [r3, #32]
  629dfc:	e5942580 	ldr	r2, [r4, #1408]
  629e00:	e5943530 	ldr	r3, [r4, #1328]
  629e04:	e59f1118 	ldr	r1, [pc, #280]	; 629f24 <_ZN7Vehicle15UpdateCarSoundsEv+0x284>
  629e08:	e3730001 	cmn	r3, #1	; 0x1
  629e0c:	03a03000 	moveq	r3, #0	; 0x0
  629e10:	e79f1001 	ldr	r1, [pc, r1]
  629e14:	05823020 	streq	r3, [r2, #32]
  629e18:	edd17a00 	flds	s15, [r1]
  629e1c:	eefc7ae7 	ftouizs	s15, s15
  629e20:	e59435b4 	ldr	r3, [r4, #1460]
  629e24:	05942580 	ldreq	r2, [r4, #1408]
  629e28:	ee171a90 	fmrs	r1, s15
  629e2c:	eef77a00 	fconsts	s15, #112
  629e30:	e0613003 	rsb	r3, r1, r3
  629e34:	e58435b4 	str	r3, [r4, #1460]
  629e38:	e3530000 	cmp	r3, #0	; 0x0
  629e3c:	b3a03000 	movlt	r3, #0	; 0x0
  629e40:	b58435b4 	strlt	r3, [r4, #1460]
  629e44:	edc27a04 	fsts	s15, [r2, #16]
  629e48:	e5943580 	ldr	r3, [r4, #1408]
  629e4c:	e5932008 	ldr	r2, [r3, #8]
  629e50:	e5832018 	str	r2, [r3, #24]
  629e54:	e5943580 	ldr	r3, [r4, #1408]
  629e58:	e5932008 	ldr	r2, [r3, #8]
  629e5c:	e5832014 	str	r2, [r3, #20]
  629e60:	e5941580 	ldr	r1, [r4, #1408]
  629e64:	e5913020 	ldr	r3, [r1, #32]
  629e68:	e3530000 	cmp	r3, #0	; 0x0
  629e6c:	1a000002 	bne	629e7c <_ZN7Vehicle15UpdateCarSoundsEv+0x1dc>
  629e70:	e5943050 	ldr	r3, [r4, #80]
  629e74:	e3530f49 	cmp	r3, #292	; 0x124
  629e78:	0a00001f 	beq	629efc <_ZN7Vehicle15UpdateCarSoundsEv+0x25c>
  629e7c:	e594057c 	ldr	r0, [r4, #1404]
  629e80:	ebfc3b2a 	bl	538b30 <_ZN9CarSounds6UpdateEP18CSUpdateParameters>
  629e84:	e5942530 	ldr	r2, [r4, #1328]
  629e88:	ee072a90 	fmsr	s15, r2
  629e8c:	eef87ae7 	fsitos	s15, s15
  629e90:	e5943580 	ldr	r3, [r4, #1408]
  629e94:	e5d42594 	ldrb	r2, [r4, #1428]
  629e98:	e3520000 	cmp	r2, #0	; 0x0
  629e9c:	ee171a90 	fmrs	r1, s15
  629ea0:	e58415b8 	str	r1, [r4, #1464]
  629ea4:	e5932008 	ldr	r2, [r3, #8]
  629ea8:	e584258c 	str	r2, [r4, #1420]
  629eac:	e5933020 	ldr	r3, [r3, #32]
  629eb0:	e58435b0 	str	r3, [r4, #1456]
  629eb4:	13a03000 	movne	r3, #0	; 0x0
  629eb8:	15c43594 	strbne	r3, [r4, #1428]
  629ebc:	e8bd8010 	pop	{r4, pc}
  629ec0:	e5943518 	ldr	r3, [r4, #1304]
  629ec4:	e2132001 	ands	r2, r3, #1	; 0x1
  629ec8:	0affffb1 	beq	629d94 <_ZN7Vehicle15UpdateCarSoundsEv+0xf4>
  629ecc:	e5943580 	ldr	r3, [r4, #1408]
  629ed0:	e5931008 	ldr	r1, [r3, #8]
  629ed4:	e3510000 	cmp	r1, #0	; 0x0
  629ed8:	0affffae 	beq	629d98 <_ZN7Vehicle15UpdateCarSoundsEv+0xf8>
  629edc:	e5d41594 	ldrb	r1, [r4, #1428]
  629ee0:	e3510000 	cmp	r1, #0	; 0x0
  629ee4:	1affffab 	bne	629d98 <_ZN7Vehicle15UpdateCarSoundsEv+0xf8>
  629ee8:	e3520000 	cmp	r2, #0	; 0x0
  629eec:	13a02001 	movne	r2, #1	; 0x1
  629ef0:	059425b0 	ldreq	r2, [r4, #1456]
  629ef4:	e5832020 	str	r2, [r3, #32]
  629ef8:	eaffffa8 	b	629da0 <_ZN7Vehicle15UpdateCarSoundsEv+0x100>
  629efc:	ed917a02 	flds	s14, [r1, #8]
  629f00:	eeb87ac7 	fsitos	s14, s14
  629f04:	eddf7a04 	flds	s15, [pc, #16]
  629f08:	ee677a27 	fmuls	s15, s14, s15
  629f0c:	eefd7ae7 	ftosizs	s15, s15
  629f10:	edc17a02 	fsts	s15, [r1, #8]
  629f14:	e5941580 	ldr	r1, [r4, #1408]
  629f18:	eaffffd7 	b	629e7c <_ZN7Vehicle15UpdateCarSoundsEv+0x1dc>
  629f1c:	3f4ccccd 	.word	0x3f4ccccd
  629f20:	00a07138 	.word	0x00a07138
  629f24:	0085fb94 	.word	0x0085fb94
