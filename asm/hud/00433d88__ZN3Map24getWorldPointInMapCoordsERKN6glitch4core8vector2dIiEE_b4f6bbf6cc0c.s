/* _ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE
 * Map::getWorldPointInMapCoords(glitch::core::vector2d<int> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28974
 * Address: 0x00433d88  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28974
 * Status: analysis listing
 */

00433d88 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE>:
  433d88:	e92d4070 	push	{r4, r5, r6, lr}
  433d8c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  433d90:	e5d1300c 	ldrb	r3, [r1, #12]
  433d94:	e1a05001 	mov	r5, r1
  433d98:	e1a04000 	mov	r4, r0
  433d9c:	e3530000 	cmp	r3, #0	; 0x0
  433da0:	e1a06002 	mov	r6, r2
  433da4:	0a000020 	beq	433e2c <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0xa4>
  433da8:	e59f30d4 	ldr	r3, [pc, #212]	; 433e84 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0xfc>
  433dac:	e79f3003 	ldr	r3, [pc, r3]
  433db0:	ed939a03 	flds	s18, [r3, #12]
  433db4:	edd38a00 	flds	s17, [r3]
  433db8:	ed938a01 	flds	s16, [r3, #4]
  433dbc:	edd39a02 	flds	s19, [r3, #8]
  433dc0:	ee399a48 	fsubs	s18, s18, s16
  433dc4:	e59f30bc 	ldr	r3, [pc, #188]	; 433e88 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0x100>
  433dc8:	e79f3003 	ldr	r3, [pc, r3]
  433dcc:	edd37a00 	flds	s15, [r3]
  433dd0:	ed937a01 	flds	s14, [r3, #4]
  433dd4:	ee799ae8 	fsubs	s19, s19, s17
  433dd8:	edd66a00 	flds	s13, [r6]
  433ddc:	ed966a01 	flds	s12, [r6, #4]
  433de0:	eef86ae6 	fsitos	s13, s13
  433de4:	e1a00004 	mov	r0, r4
  433de8:	eeb86ac6 	fsitos	s12, s12
  433dec:	ee768ae8 	fsubs	s17, s13, s17
  433df0:	ee388a06 	fadds	s16, s16, s12
  433df4:	eeb87ac7 	fsitos	s14, s14
  433df8:	eef87ae7 	fsitos	s15, s15
  433dfc:	ee287a07 	fmuls	s14, s16, s14
  433e00:	ee687aa7 	fmuls	s15, s17, s15
  433e04:	ee877a09 	fdivs	s14, s14, s18
  433e08:	eec77aa9 	fdivs	s15, s15, s19
  433e0c:	eebd7ac7 	ftosizs	s14, s14
  433e10:	eefd7ae7 	ftosizs	s15, s15
  433e14:	ee172a10 	fmrs	r2, s14
  433e18:	e2623000 	rsb	r3, r2, #0	; 0x0
  433e1c:	e5843004 	str	r3, [r4, #4]
  433e20:	edc47a00 	fsts	s15, [r4]
  433e24:	ecbd8b04 	vldmia	sp!, {d8-d9}
  433e28:	e8bd8070 	pop	{r4, r5, r6, pc}
  433e2c:	e5913000 	ldr	r3, [r1]
  433e30:	edd18a0c 	flds	s17, [r1, #48]
  433e34:	ed918a0d 	flds	s16, [r1, #52]
  433e38:	edd19a0e 	flds	s19, [r1, #56]
  433e3c:	e3530000 	cmp	r3, #0	; 0x0
  433e40:	ed919a0f 	flds	s18, [r1, #60]
  433e44:	ee799ae8 	fsubs	s19, s19, s17
  433e48:	ee399a48 	fsubs	s18, s18, s16
  433e4c:	0a000002 	beq	433e5c <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0xd4>
  433e50:	edd37a06 	flds	s15, [r3, #24]
  433e54:	ed937a07 	flds	s14, [r3, #28]
  433e58:	eaffffde 	b	433dd8 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0x50>
  433e5c:	e59f0028 	ldr	r0, [pc, #40]	; 433e8c <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0x104>
  433e60:	e3a010a6 	mov	r1, #166	; 0xa6
  433e64:	e59f2024 	ldr	r2, [pc, #36]	; 433e90 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0x108>
  433e68:	e59f3024 	ldr	r3, [pc, #36]	; 433e94 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0x10c>
  433e6c:	e08f0000 	add	r0, pc, r0
  433e70:	e08f2002 	add	r2, pc, r2
  433e74:	e08f3003 	add	r3, pc, r3
  433e78:	ebfcf540 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433e7c:	e5953000 	ldr	r3, [r5]
  433e80:	eafffff2 	b	433e50 <_ZN3Map24getWorldPointInMapCoordsERKN6glitch4core8vector2dIiEE+0xc8>
  433e84:	00a528a0 	.word	0x00a528a0
  433e88:	00a54088 	.word	0x00a54088
  433e8c:	008f5f28 	.word	0x008f5f28
  433e90:	00903234 	.word	0x00903234
  433e94:	008f5f5c 	.word	0x008f5f5c
