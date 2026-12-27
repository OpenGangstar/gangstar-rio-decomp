/* _ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE
 * Map::getWorldPointInWorldCoords(glitch::core::vector2d<int> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20928
 * Address: 0x00433e98  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20928
 * Status: analysis listing
 */

00433e98 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE>:
  433e98:	e92d4070 	push	{r4, r5, r6, lr}
  433e9c:	ed2d8b02 	vstmdb	sp!, {d8}
  433ea0:	e5d1300c 	ldrb	r3, [r1, #12]
  433ea4:	e1a05001 	mov	r5, r1
  433ea8:	e1a04000 	mov	r4, r0
  433eac:	e3530000 	cmp	r3, #0	; 0x0
  433eb0:	e1a06002 	mov	r6, r2
  433eb4:	0a000022 	beq	433f44 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0xac>
  433eb8:	e59f30dc 	ldr	r3, [pc, #220]	; 433f9c <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0x104>
  433ebc:	e79f3003 	ldr	r3, [pc, r3]
  433ec0:	edd36a01 	flds	s13, [r3, #4]
  433ec4:	edd38a03 	flds	s17, [r3, #12]
  433ec8:	ee788ae6 	fsubs	s17, s17, s13
  433ecc:	edd37a00 	flds	s15, [r3]
  433ed0:	ed938a02 	flds	s16, [r3, #8]
  433ed4:	e59f30c4 	ldr	r3, [pc, #196]	; 433fa0 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0x108>
  433ed8:	e79f3003 	ldr	r3, [pc, r3]
  433edc:	ed937a01 	flds	s14, [r3, #4]
  433ee0:	ee388a67 	fsubs	s16, s16, s15
  433ee4:	edd37a00 	flds	s15, [r3]
  433ee8:	e5962000 	ldr	r2, [r6]
  433eec:	eeb87ac7 	fsitos	s14, s14
  433ef0:	e5963004 	ldr	r3, [r6, #4]
  433ef4:	e1a00004 	mov	r0, r4
  433ef8:	e2422c02 	sub	r2, r2, #512	; 0x200
  433efc:	ee062a90 	fmsr	s13, r2
  433f00:	e2433c02 	sub	r3, r3, #512	; 0x200
  433f04:	ee063a10 	fmsr	s12, r3
  433f08:	eef86ae6 	fsitos	s13, s13
  433f0c:	eeb86ac6 	fsitos	s12, s12
  433f10:	ee666a88 	fmuls	s13, s13, s16
  433f14:	ee286a86 	fmuls	s12, s17, s12
  433f18:	eef87ae7 	fsitos	s15, s15
  433f1c:	ee867a07 	fdivs	s14, s12, s14
  433f20:	eec67aa7 	fdivs	s15, s13, s15
  433f24:	eebd7ac7 	ftosizs	s14, s14
  433f28:	eefd7ae7 	ftosizs	s15, s15
  433f2c:	ee172a10 	fmrs	r2, s14
  433f30:	e2623000 	rsb	r3, r2, #0	; 0x0
  433f34:	e5843004 	str	r3, [r4, #4]
  433f38:	edc47a00 	fsts	s15, [r4]
  433f3c:	ecbd8b02 	vldmia	sp!, {d8}
  433f40:	e8bd8070 	pop	{r4, r5, r6, pc}
  433f44:	e5913000 	ldr	r3, [r1]
  433f48:	edd17a0c 	flds	s15, [r1, #48]
  433f4c:	ed918a0e 	flds	s16, [r1, #56]
  433f50:	edd18a0f 	flds	s17, [r1, #60]
  433f54:	e3530000 	cmp	r3, #0	; 0x0
  433f58:	ee388a67 	fsubs	s16, s16, s15
  433f5c:	edd17a0d 	flds	s15, [r1, #52]
  433f60:	ee788ae7 	fsubs	s17, s17, s15
  433f64:	0a000002 	beq	433f74 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0xdc>
  433f68:	edd37a06 	flds	s15, [r3, #24]
  433f6c:	ed937a07 	flds	s14, [r3, #28]
  433f70:	eaffffdc 	b	433ee8 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0x50>
  433f74:	e59f0028 	ldr	r0, [pc, #40]	; 433fa4 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0x10c>
  433f78:	e3a010a6 	mov	r1, #166	; 0xa6
  433f7c:	e59f2024 	ldr	r2, [pc, #36]	; 433fa8 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0x110>
  433f80:	e59f3024 	ldr	r3, [pc, #36]	; 433fac <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0x114>
  433f84:	e08f0000 	add	r0, pc, r0
  433f88:	e08f2002 	add	r2, pc, r2
  433f8c:	e08f3003 	add	r3, pc, r3
  433f90:	ebfcf4fa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433f94:	e5953000 	ldr	r3, [r5]
  433f98:	eafffff2 	b	433f68 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE+0xd0>
  433f9c:	00a52790 	.word	0x00a52790
  433fa0:	00a53f78 	.word	0x00a53f78
  433fa4:	008f5e10 	.word	0x008f5e10
  433fa8:	0090311c 	.word	0x0090311c
  433fac:	008f5e44 	.word	0x008f5e44
