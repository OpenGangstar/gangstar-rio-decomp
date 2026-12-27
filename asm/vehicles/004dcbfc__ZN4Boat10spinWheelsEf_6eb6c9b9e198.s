/* _ZN4Boat10spinWheelsEf
 * Boat::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25180
 * Address: 0x004dcbfc  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 25180
 * Status: analysis listing
 */

004dcbfc <_ZN4Boat10spinWheelsEf>:
  4dcbfc:	e92d4030 	push	{r4, r5, lr}
  4dcc00:	ed2d8b02 	vstmdb	sp!, {d8}
  4dcc04:	e5903824 	ldr	r3, [r0, #2084]
  4dcc08:	ee081a10 	fmsr	s16, r1
  4dcc0c:	e24dd024 	sub	sp, sp, #36	; 0x24
  4dcc10:	e1a04000 	mov	r4, r0
  4dcc14:	e3530000 	cmp	r3, #0	; 0x0
  4dcc18:	0a000002 	beq	4dcc28 <_ZN4Boat10spinWheelsEf+0x2c>
  4dcc1c:	e5903848 	ldr	r3, [r0, #2120]
  4dcc20:	e3530000 	cmp	r3, #0	; 0x0
  4dcc24:	1a000002 	bne	4dcc34 <_ZN4Boat10spinWheelsEf+0x38>
  4dcc28:	e28dd024 	add	sp, sp, #36	; 0x24
  4dcc2c:	ecbd8b02 	vldmia	sp!, {d8}
  4dcc30:	e8bd8030 	pop	{r4, r5, pc}
  4dcc34:	ebfad03d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4dcc38:	e5943848 	ldr	r3, [r4, #2120]
  4dcc3c:	e3530001 	cmp	r3, #1	; 0x1
  4dcc40:	0a000036 	beq	4dcd20 <_ZN4Boat10spinWheelsEf+0x124>
  4dcc44:	e3530003 	cmp	r3, #3	; 0x3
  4dcc48:	0a00001e 	beq	4dccc8 <_ZN4Boat10spinWheelsEf+0xcc>
  4dcc4c:	e2843d21 	add	r3, r4, #2112	; 0x840
  4dcc50:	e283300c 	add	r3, r3, #12	; 0xc
  4dcc54:	edd36a00 	flds	s13, [r3]
  4dcc58:	e2843d1b 	add	r3, r4, #1728	; 0x6c0
  4dcc5c:	eeb76a00 	fconsts	s12, #112
  4dcc60:	e2833004 	add	r3, r3, #4	; 0x4
  4dcc64:	ed937a00 	flds	s14, [r3]
  4dcc68:	eddf7a42 	flds	s15, [pc, #264]
  4dcc6c:	edcd7a07 	fsts	s15, [sp, #28]
  4dcc70:	edcd7a01 	fsts	s15, [sp, #4]
  4dcc74:	edcd7a02 	fsts	s15, [sp, #8]
  4dcc78:	edcd7a03 	fsts	s15, [sp, #12]
  4dcc7c:	edcd7a05 	fsts	s15, [sp, #20]
  4dcc80:	e28d5004 	add	r5, sp, #4	; 0x4
  4dcc84:	e28d2014 	add	r2, sp, #20	; 0x14
  4dcc88:	e1a00005 	mov	r0, r5
  4dcc8c:	ee087a26 	fmacs	s14, s16, s13
  4dcc90:	ed8d6a06 	fsts	s12, [sp, #24]
  4dcc94:	ed8d6a04 	fsts	s12, [sp, #16]
  4dcc98:	eef17a47 	fnegs	s15, s14
  4dcc9c:	ee173a10 	fmrs	r3, s14
  4dcca0:	e58436c4 	str	r3, [r4, #1732]
  4dcca4:	ee171a90 	fmrs	r1, s15
  4dcca8:	ebff19f1 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4dccac:	e5943824 	ldr	r3, [r4, #2084]
  4dccb0:	e1a01005 	mov	r1, r5
  4dccb4:	e1a00003 	mov	r0, r3
  4dccb8:	e5933000 	ldr	r3, [r3]
  4dccbc:	e1a0e00f 	mov	lr, pc
  4dccc0:	e593f0a0 	ldr	pc, [r3, #160]
  4dccc4:	eaffffd7 	b	4dcc28 <_ZN4Boat10spinWheelsEf+0x2c>
  4dccc8:	eddf7a2b 	flds	s15, [pc, #172]
  4dcccc:	ee886a27 	fdivs	s12, s16, s15
  4dccd0:	e2843d21 	add	r3, r4, #2112	; 0x840
  4dccd4:	eddf7a27 	flds	s15, [pc, #156]
  4dccd8:	e2833004 	add	r3, r3, #4	; 0x4
  4dccdc:	ed937a00 	flds	s14, [r3]
  4dcce0:	e2843d21 	add	r3, r4, #2112	; 0x840
  4dcce4:	e283300c 	add	r3, r3, #12	; 0xc
  4dcce8:	edd36a00 	flds	s13, [r3]
  4dccec:	ee266a07 	fmuls	s12, s12, s14
  4dccf0:	eebe7a00 	fconsts	s14, #224
  4dccf4:	ee466a07 	fmacs	s13, s12, s14
  4dccf8:	eef46ae7 	fcmpes	s13, s15
  4dccfc:	ee163a90 	fmrs	r3, s13
  4dcd00:	e584384c 	str	r3, [r4, #2124]
  4dcd04:	eef1fa10 	fmstat
  4dcd08:	9e173a90 	fmrsls	r3, s15
  4dcd0c:	9ef06a67 	fcpysls	s13, s15
  4dcd10:	9584384c 	strls	r3, [r4, #2124]
  4dcd14:	93a03000 	movls	r3, #0	; 0x0
  4dcd18:	95843848 	strls	r3, [r4, #2120]
  4dcd1c:	eaffffcd 	b	4dcc58 <_ZN4Boat10spinWheelsEf+0x5c>
  4dcd20:	e2843d21 	add	r3, r4, #2112	; 0x840
  4dcd24:	e2833004 	add	r3, r3, #4	; 0x4
  4dcd28:	ed937a00 	flds	s14, [r3]
  4dcd2c:	ee286a07 	fmuls	s12, s16, s14
  4dcd30:	e2843d21 	add	r3, r4, #2112	; 0x840
  4dcd34:	e283300c 	add	r3, r3, #12	; 0xc
  4dcd38:	edd37a00 	flds	s15, [r3]
  4dcd3c:	eef06a47 	fcpys	s13, s14
  4dcd40:	ed9f7a0d 	flds	s14, [pc, #52]
  4dcd44:	ee866a07 	fdivs	s12, s12, s14
  4dcd48:	eeb67a00 	fconsts	s14, #96
  4dcd4c:	ee467a07 	fmacs	s15, s12, s14
  4dcd50:	eef47ae6 	fcmpes	s15, s13
  4dcd54:	ee173a90 	fmrs	r3, s15
  4dcd58:	e584384c 	str	r3, [r4, #2124]
  4dcd5c:	eef1fa10 	fmstat
  4dcd60:	ae163a90 	fmrsge	r3, s13
  4dcd64:	bef06a67 	fcpyslt	s13, s15
  4dcd68:	a584384c 	strge	r3, [r4, #2124]
  4dcd6c:	a3a03002 	movge	r3, #2	; 0x2
  4dcd70:	a5843848 	strge	r3, [r4, #2120]
  4dcd74:	eaffffb7 	b	4dcc58 <_ZN4Boat10spinWheelsEf+0x5c>
  4dcd78:	00000000 	.word	0x00000000
  4dcd7c:	447a0000 	.word	0x447a0000
