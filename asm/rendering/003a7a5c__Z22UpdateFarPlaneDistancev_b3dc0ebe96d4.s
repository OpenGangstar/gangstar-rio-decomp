/* _Z22UpdateFarPlaneDistancev
 * UpdateFarPlaneDistance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36411
 * Address: 0x003a7a5c  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:UpdateFarPlaneDistance
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36411
 * Status: analysis listing
 */

003a7a5c <_Z22UpdateFarPlaneDistancev>:
  3a7a5c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3a7a60:	ed2d8b02 	vstmdb	sp!, {d8}
  3a7a64:	e59f4204 	ldr	r4, [pc, #516]	; 3a7c70 <_Z22UpdateFarPlaneDistancev+0x214>
  3a7a68:	e59f5204 	ldr	r5, [pc, #516]	; 3a7c74 <_Z22UpdateFarPlaneDistancev+0x218>
  3a7a6c:	e24dd014 	sub	sp, sp, #20	; 0x14
  3a7a70:	e08f4004 	add	r4, pc, r4
  3a7a74:	e59f81fc 	ldr	r8, [pc, #508]	; 3a7c78 <_Z22UpdateFarPlaneDistancev+0x21c>
  3a7a78:	e7942005 	ldr	r2, [r4, r5]
  3a7a7c:	e7943008 	ldr	r3, [r4, r8]
  3a7a80:	e5922000 	ldr	r2, [r2]
  3a7a84:	e5933000 	ldr	r3, [r3]
  3a7a88:	e592605c 	ldr	r6, [r2, #92]
  3a7a8c:	e3530000 	cmp	r3, #0	; 0x0
  3a7a90:	e5927060 	ldr	r7, [r2, #96]
  3a7a94:	e1a01006 	mov	r1, r6
  3a7a98:	0a000068 	beq	3a7c40 <_Z22UpdateFarPlaneDistancev+0x1e4>
  3a7a9c:	e1a00003 	mov	r0, r3
  3a7aa0:	e5933000 	ldr	r3, [r3]
  3a7aa4:	e1a0e00f 	mov	lr, pc
  3a7aa8:	e593f140 	ldr	pc, [r3, #320]
  3a7aac:	e250a000 	subs	sl, r0, #0	; 0x0
  3a7ab0:	0a00004a 	beq	3a7be0 <_Z22UpdateFarPlaneDistancev+0x184>
  3a7ab4:	e59a0050 	ldr	r0, [sl, #80]
  3a7ab8:	eb08cbc5 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3a7abc:	e3500000 	cmp	r0, #0	; 0x0
  3a7ac0:	0a00003c 	beq	3a7bb8 <_Z22UpdateFarPlaneDistancev+0x15c>
  3a7ac4:	e7943008 	ldr	r3, [r4, r8]
  3a7ac8:	e28d0004 	add	r0, sp, #4	; 0x4
  3a7acc:	e5933000 	ldr	r3, [r3]
  3a7ad0:	e1a01003 	mov	r1, r3
  3a7ad4:	e5933000 	ldr	r3, [r3]
  3a7ad8:	e1a0e00f 	mov	lr, pc
  3a7adc:	e593f06c 	ldr	pc, [r3, #108]
  3a7ae0:	eddd7a03 	flds	s15, [sp, #12]
  3a7ae4:	ed9f7a5b 	flds	s14, [pc, #364]
  3a7ae8:	eef47ac7 	fcmpes	s15, s14
  3a7aec:	eef1fa10 	fmstat
  3a7af0:	da00003b 	ble	3a7be4 <_Z22UpdateFarPlaneDistancev+0x188>
  3a7af4:	e7943005 	ldr	r3, [r4, r5]
  3a7af8:	eef07a47 	fcpys	s15, s14
  3a7afc:	e59f5178 	ldr	r5, [pc, #376]	; 3a7c7c <_Z22UpdateFarPlaneDistancev+0x220>
  3a7b00:	e59f8178 	ldr	r8, [pc, #376]	; 3a7c80 <_Z22UpdateFarPlaneDistancev+0x224>
  3a7b04:	e5933000 	ldr	r3, [r3]
  3a7b08:	ed937a17 	flds	s14, [r3, #92]
  3a7b0c:	eeb87ac7 	fsitos	s14, s14
  3a7b10:	e7941005 	ldr	r1, [r4, r5]
  3a7b14:	e7942008 	ldr	r2, [r4, r8]
  3a7b18:	ed817a00 	fsts	s14, [r1]
  3a7b1c:	ed937a18 	flds	s14, [r3, #96]
  3a7b20:	eeb87ac7 	fsitos	s14, s14
  3a7b24:	ed827a00 	fsts	s14, [r2]
  3a7b28:	ed9f7a4b 	flds	s14, [pc, #300]
  3a7b2c:	ee777ac7 	fsubs	s15, s15, s14
  3a7b30:	ed9f7a4a 	flds	s14, [pc, #296]
  3a7b34:	ee056a10 	fmsr	s10, r6
  3a7b38:	ee878a87 	fdivs	s16, s15, s14
  3a7b3c:	ed9f7a48 	flds	s14, [pc, #288]
  3a7b40:	eef17ac8 	fsqrts	s15, s16
  3a7b44:	eef86ac5 	fsitos	s13, s10
  3a7b48:	eef47a67 	fcmps	s15, s15
  3a7b4c:	ee668a87 	fmuls	s17, s13, s14
  3a7b50:	eef1fa10 	fmstat
  3a7b54:	1a00003b 	bne	3a7c48 <_Z22UpdateFarPlaneDistancev+0x1ec>
  3a7b58:	ee047a10 	fmsr	s8, r7
  3a7b5c:	eef84ac4 	fsitos	s9, s8
  3a7b60:	e7943008 	ldr	r3, [r4, r8]
  3a7b64:	edd35a00 	flds	s11, [r3]
  3a7b68:	ed9f5a3e 	flds	s10, [pc, #248]
  3a7b6c:	e7942005 	ldr	r2, [r4, r5]
  3a7b70:	ed927a00 	flds	s14, [r2]
  3a7b74:	e59f1108 	ldr	r1, [pc, #264]	; 3a7c84 <_Z22UpdateFarPlaneDistancev+0x228>
  3a7b78:	e7941001 	ldr	r1, [r4, r1]
  3a7b7c:	eeb04a65 	fcpys	s8, s11
  3a7b80:	eeb76a00 	fconsts	s12, #112
  3a7b84:	ee144a85 	fmscs	s8, s9, s10
  3a7b88:	ee086a48 	fnmacs	s12, s16, s16
  3a7b8c:	eef06a68 	fcpys	s13, s17
  3a7b90:	ee475a84 	fmacs	s11, s15, s8
  3a7b94:	ee778a68 	fsubs	s17, s14, s17
  3a7b98:	edc35a00 	fsts	s11, [r3]
  3a7b9c:	eeb07a08 	fconsts	s14, #8
  3a7ba0:	eef27a08 	fconsts	s15, #40
  3a7ba4:	ee486a86 	fmacs	s13, s17, s12
  3a7ba8:	ee087a27 	fmacs	s14, s16, s15
  3a7bac:	edc26a00 	fsts	s13, [r2]
  3a7bb0:	ed817a00 	fsts	s14, [r1]
  3a7bb4:	ea00001e 	b	3a7c34 <_Z22UpdateFarPlaneDistancev+0x1d8>
  3a7bb8:	e59f20c8 	ldr	r2, [pc, #200]	; 3a7c88 <_Z22UpdateFarPlaneDistancev+0x22c>
  3a7bbc:	e59a3050 	ldr	r3, [sl, #80]
  3a7bc0:	e7942002 	ldr	r2, [r4, r2]
  3a7bc4:	e1a01303 	lsl	r1, r3, #6
  3a7bc8:	e5922010 	ldr	r2, [r2, #16]
  3a7bcc:	e0413183 	sub	r3, r1, r3, lsl #3
  3a7bd0:	e0823003 	add	r3, r2, r3
  3a7bd4:	e5933010 	ldr	r3, [r3, #16]
  3a7bd8:	e3530007 	cmp	r3, #7	; 0x7
  3a7bdc:	0affffb8 	beq	3a7ac4 <_Z22UpdateFarPlaneDistancev+0x68>
  3a7be0:	eddf7a21 	flds	s15, [pc, #132]
  3a7be4:	e7943005 	ldr	r3, [r4, r5]
  3a7be8:	ed9f7a1b 	flds	s14, [pc, #108]
  3a7bec:	eef47ac7 	fcmpes	s15, s14
  3a7bf0:	e5932000 	ldr	r2, [r3]
  3a7bf4:	eef1fa10 	fmstat
  3a7bf8:	b3a03000 	movlt	r3, #0	; 0x0
  3a7bfc:	a3a03001 	movge	r3, #1	; 0x1
  3a7c00:	e592105c 	ldr	r1, [r2, #92]
  3a7c04:	ee041a10 	fmsr	s8, r1
  3a7c08:	eeb87ac4 	fsitos	s14, s8
  3a7c0c:	e59f5068 	ldr	r5, [pc, #104]	; 3a7c7c <_Z22UpdateFarPlaneDistancev+0x220>
  3a7c10:	e3530000 	cmp	r3, #0	; 0x0
  3a7c14:	e59f8064 	ldr	r8, [pc, #100]	; 3a7c80 <_Z22UpdateFarPlaneDistancev+0x224>
  3a7c18:	e7941005 	ldr	r1, [r4, r5]
  3a7c1c:	e7943008 	ldr	r3, [r4, r8]
  3a7c20:	ed817a00 	fsts	s14, [r1]
  3a7c24:	ed927a18 	flds	s14, [r2, #96]
  3a7c28:	eeb87ac7 	fsitos	s14, s14
  3a7c2c:	ed837a00 	fsts	s14, [r3]
  3a7c30:	1affffbc 	bne	3a7b28 <_Z22UpdateFarPlaneDistancev+0xcc>
  3a7c34:	e28dd014 	add	sp, sp, #20	; 0x14
  3a7c38:	ecbd8b02 	vldmia	sp!, {d8}
  3a7c3c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3a7c40:	eddf7a09 	flds	s15, [pc, #36]
  3a7c44:	eaffffee 	b	3a7c04 <_Z22UpdateFarPlaneDistancev+0x1a8>
  3a7c48:	ee180a10 	fmrs	r0, s16
  3a7c4c:	ebff22f5 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3a7c50:	ee070a90 	fmsr	s15, r0
  3a7c54:	eaffffbf 	b	3a7b58 <_Z22UpdateFarPlaneDistancev+0xfc>
  3a7c58:	469c4000 	.word	0x469c4000
  3a7c5c:	459c4000 	.word	0x459c4000
  3a7c60:	466a6000 	.word	0x466a6000
  3a7c64:	3ecccccd 	.word	0x3ecccccd
  3a7c68:	3fe66666 	.word	0x3fe66666
  3a7c6c:	00000000 	.word	0x00000000
  3a7c70:	00adda34 	.word	0x00adda34
  3a7c74:	000019f8 	.word	0x000019f8
  3a7c78:	00003748 	.word	0x00003748
  3a7c7c:	0000154c 	.word	0x0000154c
  3a7c80:	00000f90 	.word	0x00000f90
  3a7c84:	000033c0 	.word	0x000033c0
  3a7c88:	00003600 	.word	0x00003600
