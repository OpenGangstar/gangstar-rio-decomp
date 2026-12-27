/* _ZN9Character5climbEfN6glitch4core8vector3dIfEE
 * Character::climb(float, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21069
 * Address: 0x005809f0  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21069
 * Status: analysis listing
 */

005809f0 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE>:
  5809f0:	e92d4030 	push	{r4, r5, lr}
  5809f4:	eddf7a5a 	flds	s15, [pc, #360]
  5809f8:	ed2d8b02 	vstmdb	sp!, {d8}
  5809fc:	ee081a10 	fmsr	s16, r1
  580a00:	eeb48ae7 	fcmpes	s16, s15
  580a04:	e24dd014 	sub	sp, sp, #20	; 0x14
  580a08:	e1a05002 	mov	r5, r2
  580a0c:	e1a04000 	mov	r4, r0
  580a10:	eef1fa10 	fmstat
  580a14:	da000027 	ble	580ab8 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0xc8>
  580a18:	eddf7a52 	flds	s15, [pc, #328]
  580a1c:	ee388a67 	fsubs	s16, s16, s15
  580a20:	eddf7a51 	flds	s15, [pc, #324]
  580a24:	ee172a90 	fmrs	r2, s15
  580a28:	e584264c 	str	r2, [r4, #1612]
  580a2c:	e3a03001 	mov	r3, #1	; 0x1
  580a30:	e5842640 	str	r2, [r4, #1600]
  580a34:	e3a02008 	mov	r2, #8	; 0x8
  580a38:	e5c43654 	strb	r3, [r4, #1620]
  580a3c:	e5842638 	str	r2, [r4, #1592]
  580a40:	ed9f7a4a 	flds	s14, [pc, #296]
  580a44:	e5843650 	str	r3, [r4, #1616]
  580a48:	ee172a10 	fmrs	r2, s14
  580a4c:	ee183a10 	fmrs	r3, s16
  580a50:	e5842658 	str	r2, [r4, #1624]
  580a54:	e5843644 	str	r3, [r4, #1604]
  580a58:	ee172a90 	fmrs	r2, s15
  580a5c:	e5842648 	str	r2, [r4, #1608]
  580a60:	e3a03000 	mov	r3, #0	; 0x0
  580a64:	e5c43900 	strb	r3, [r4, #2304]
  580a68:	edd56a00 	flds	s13, [r5]
  580a6c:	ed957a01 	flds	s14, [r5, #4]
  580a70:	edd57a02 	flds	s15, [r5, #8]
  580a74:	eef16a66 	fnegs	s13, s13
  580a78:	e28d1004 	add	r1, sp, #4	; 0x4
  580a7c:	e1a00004 	mov	r0, r4
  580a80:	eeb17a47 	fnegs	s14, s14
  580a84:	edcd6a01 	fsts	s13, [sp, #4]
  580a88:	eef17a67 	fnegs	s15, s15
  580a8c:	ed8d7a02 	fsts	s14, [sp, #8]
  580a90:	edcd7a03 	fsts	s15, [sp, #12]
  580a94:	ebffbf4c 	bl	5707cc <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE>
  580a98:	e1a00004 	mov	r0, r4
  580a9c:	e3a01001 	mov	r1, #1	; 0x1
  580aa0:	ebffffbd 	bl	58099c <_ZN9Character11setClimbingEb>
  580aa4:	e3a03001 	mov	r3, #1	; 0x1
  580aa8:	e5c4363c 	strb	r3, [r4, #1596]
  580aac:	e28dd014 	add	sp, sp, #20	; 0x14
  580ab0:	ecbd8b02 	vldmia	sp!, {d8}
  580ab4:	e8bd8030 	pop	{r4, r5, pc}
  580ab8:	ebffa370 	bl	569880 <_ZNK9Character9isInWaterEv>
  580abc:	e3500000 	cmp	r0, #0	; 0x0
  580ac0:	1affffd4 	bne	580a18 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0x28>
  580ac4:	ed9f7a2a 	flds	s14, [pc, #168]
  580ac8:	eeb48ac7 	fcmpes	s16, s14
  580acc:	eef1fa10 	fmstat
  580ad0:	da000009 	ble	580afc <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0x10c>
  580ad4:	eddf7a27 	flds	s15, [pc, #156]
  580ad8:	e3a03001 	mov	r3, #1	; 0x1
  580adc:	ee388a67 	fsubs	s16, s16, s15
  580ae0:	e5c43654 	strb	r3, [r4, #1620]
  580ae4:	eddf7a20 	flds	s15, [pc, #128]
  580ae8:	ee172a90 	fmrs	r2, s15
  580aec:	e584264c 	str	r2, [r4, #1612]
  580af0:	e5842640 	str	r2, [r4, #1600]
  580af4:	e3a02005 	mov	r2, #5	; 0x5
  580af8:	eaffffcf 	b	580a3c <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0x4c>
  580afc:	eef37a0e 	fconsts	s15, #62
  580b00:	eeb48ae7 	fcmpes	s16, s15
  580b04:	eef1fa10 	fmstat
  580b08:	aa000003 	bge	580b1c <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0x12c>
  580b0c:	e5943638 	ldr	r3, [r4, #1592]
  580b10:	e3530000 	cmp	r3, #0	; 0x0
  580b14:	0affffe4 	beq	580aac <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0xbc>
  580b18:	eaffffd0 	b	580a60 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0x70>
  580b1c:	ee388a47 	fsubs	s16, s16, s14
  580b20:	e3a03001 	mov	r3, #1	; 0x1
  580b24:	eddf7a10 	flds	s15, [pc, #64]
  580b28:	e5c43654 	strb	r3, [r4, #1620]
  580b2c:	ee172a90 	fmrs	r2, s15
  580b30:	ed9f7a0e 	flds	s14, [pc, #56]
  580b34:	e584264c 	str	r2, [r4, #1612]
  580b38:	e3a02002 	mov	r2, #2	; 0x2
  580b3c:	e5843650 	str	r3, [r4, #1616]
  580b40:	e5842638 	str	r2, [r4, #1592]
  580b44:	ee172a10 	fmrs	r2, s14
  580b48:	e5842658 	str	r2, [r4, #1624]
  580b4c:	ee172a90 	fmrs	r2, s15
  580b50:	e5842640 	str	r2, [r4, #1600]
  580b54:	e5842648 	str	r2, [r4, #1608]
  580b58:	ee183a10 	fmrs	r3, s16
  580b5c:	e5843644 	str	r3, [r4, #1604]
  580b60:	eaffffbe 	b	580a60 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE+0x70>
  580b64:	43160000 	.word	0x43160000
  580b68:	43960000 	.word	0x43960000
  580b6c:	00000000 	.word	0x00000000
  580b70:	459c4000 	.word	0x459c4000
  580b74:	42480000 	.word	0x42480000
  580b78:	42c80000 	.word	0x42c80000
