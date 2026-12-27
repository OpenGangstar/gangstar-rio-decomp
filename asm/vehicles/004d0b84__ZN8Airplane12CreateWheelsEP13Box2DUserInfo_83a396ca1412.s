/* _ZN8Airplane12CreateWheelsEP13Box2DUserInfo
 * Airplane::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15555
 * Address: 0x004d0b84  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 15555
 * Status: analysis listing
 */

004d0b84 <_ZN8Airplane12CreateWheelsEP13Box2DUserInfo>:
  4d0b84:	e92d4070 	push	{r4, r5, r6, lr}
  4d0b88:	ed2d8b02 	vstmdb	sp!, {d8}
  4d0b8c:	e59052e0 	ldr	r5, [r0, #736]
  4d0b90:	e1a04000 	mov	r4, r0
  4d0b94:	e5953050 	ldr	r3, [r5, #80]
  4d0b98:	e3530000 	cmp	r3, #0	; 0x0
  4d0b9c:	0a00005d 	beq	4d0d18 <_ZN8Airplane12CreateWheelsEP13Box2DUserInfo+0x194>
  4d0ba0:	e5953000 	ldr	r3, [r5]
  4d0ba4:	ed9f8a5d 	flds	s16, [pc, #372]
  4d0ba8:	e1a00003 	mov	r0, r3
  4d0bac:	e5933000 	ldr	r3, [r3]
  4d0bb0:	e1a0e00f 	mov	lr, pc
  4d0bb4:	e593f0a4 	ldr	pc, [r3, #164]
  4d0bb8:	edd06a02 	flds	s13, [r0, #8]
  4d0bbc:	ed907a00 	flds	s14, [r0]
  4d0bc0:	edd07a01 	flds	s15, [r0, #4]
  4d0bc4:	edc56a08 	fsts	s13, [r5, #32]
  4d0bc8:	ed857a06 	fsts	s14, [r5, #24]
  4d0bcc:	edc57a07 	fsts	s15, [r5, #28]
  4d0bd0:	e59432e0 	ldr	r3, [r4, #736]
  4d0bd4:	ed838a08 	fsts	s16, [r3, #32]
  4d0bd8:	e59432e0 	ldr	r3, [r4, #736]
  4d0bdc:	e2835050 	add	r5, r3, #80	; 0x50
  4d0be0:	e5933050 	ldr	r3, [r3, #80]
  4d0be4:	e1a00003 	mov	r0, r3
  4d0be8:	e5933000 	ldr	r3, [r3]
  4d0bec:	e1a0e00f 	mov	lr, pc
  4d0bf0:	e593f0a4 	ldr	pc, [r3, #164]
  4d0bf4:	edd06a02 	flds	s13, [r0, #8]
  4d0bf8:	ed907a00 	flds	s14, [r0]
  4d0bfc:	edd07a01 	flds	s15, [r0, #4]
  4d0c00:	edc56a08 	fsts	s13, [r5, #32]
  4d0c04:	ed857a06 	fsts	s14, [r5, #24]
  4d0c08:	edc57a07 	fsts	s15, [r5, #28]
  4d0c0c:	e59432e0 	ldr	r3, [r4, #736]
  4d0c10:	ed838a1c 	fsts	s16, [r3, #112]
  4d0c14:	e59432e0 	ldr	r3, [r4, #736]
  4d0c18:	e28350a0 	add	r5, r3, #160	; 0xa0
  4d0c1c:	e59330a0 	ldr	r3, [r3, #160]
  4d0c20:	e1a00003 	mov	r0, r3
  4d0c24:	e5933000 	ldr	r3, [r3]
  4d0c28:	e1a0e00f 	mov	lr, pc
  4d0c2c:	e593f0a4 	ldr	pc, [r3, #164]
  4d0c30:	edd06a02 	flds	s13, [r0, #8]
  4d0c34:	ed907a00 	flds	s14, [r0]
  4d0c38:	edd07a01 	flds	s15, [r0, #4]
  4d0c3c:	edc56a08 	fsts	s13, [r5, #32]
  4d0c40:	ed857a06 	fsts	s14, [r5, #24]
  4d0c44:	edc57a07 	fsts	s15, [r5, #28]
  4d0c48:	e59432e0 	ldr	r3, [r4, #736]
  4d0c4c:	ed838a30 	fsts	s16, [r3, #192]
  4d0c50:	e59432e0 	ldr	r3, [r4, #736]
  4d0c54:	e28350f0 	add	r5, r3, #240	; 0xf0
  4d0c58:	e59330f0 	ldr	r3, [r3, #240]
  4d0c5c:	e1a00003 	mov	r0, r3
  4d0c60:	e5933000 	ldr	r3, [r3]
  4d0c64:	e1a0e00f 	mov	lr, pc
  4d0c68:	e593f0a4 	ldr	pc, [r3, #164]
  4d0c6c:	eeb71a00 	fconsts	s2, #112
  4d0c70:	edd06a02 	flds	s13, [r0, #8]
  4d0c74:	ed907a00 	flds	s14, [r0]
  4d0c78:	edd07a01 	flds	s15, [r0, #4]
  4d0c7c:	edc56a08 	fsts	s13, [r5, #32]
  4d0c80:	ed857a06 	fsts	s14, [r5, #24]
  4d0c84:	edc57a07 	fsts	s15, [r5, #28]
  4d0c88:	e59432e0 	ldr	r3, [r4, #736]
  4d0c8c:	ed838a44 	fsts	s16, [r3, #272]
  4d0c90:	edd47ab7 	flds	s15, [r4, #732]
  4d0c94:	eef87ae7 	fsitos	s15, s15
  4d0c98:	e59432e0 	ldr	r3, [r4, #736]
  4d0c9c:	edd31a06 	flds	s3, [r3, #24]
  4d0ca0:	ed932a07 	flds	s4, [r3, #28]
  4d0ca4:	edd32a08 	flds	s5, [r3, #32]
  4d0ca8:	e2832050 	add	r2, r3, #80	; 0x50
  4d0cac:	ed926a08 	flds	s12, [r2, #32]
  4d0cb0:	ed927a06 	flds	s14, [r2, #24]
  4d0cb4:	edd26a07 	flds	s13, [r2, #28]
  4d0cb8:	e28320a0 	add	r2, r3, #160	; 0xa0
  4d0cbc:	ed924a08 	flds	s8, [r2, #32]
  4d0cc0:	ed923a06 	flds	s6, [r2, #24]
  4d0cc4:	edd23a07 	flds	s7, [r2, #28]
  4d0cc8:	eec17a27 	fdivs	s15, s2, s15
  4d0ccc:	e28330f0 	add	r3, r3, #240	; 0xf0
  4d0cd0:	edd35a08 	flds	s11, [r3, #32]
  4d0cd4:	edd34a06 	flds	s9, [r3, #24]
  4d0cd8:	ed935a07 	flds	s10, [r3, #28]
  4d0cdc:	ee317a87 	fadds	s14, s3, s14
  4d0ce0:	ee726a26 	fadds	s13, s4, s13
  4d0ce4:	ee326a86 	fadds	s12, s5, s12
  4d0ce8:	ee377a03 	fadds	s14, s14, s6
  4d0cec:	ee766aa3 	fadds	s13, s13, s7
  4d0cf0:	ee366a04 	fadds	s12, s12, s8
  4d0cf4:	ee377a24 	fadds	s14, s14, s9
  4d0cf8:	ee766a85 	fadds	s13, s13, s10
  4d0cfc:	ee366a25 	fadds	s12, s12, s11
  4d0d00:	ee277a27 	fmuls	s14, s14, s15
  4d0d04:	ee266a27 	fmuls	s12, s12, s15
  4d0d08:	ed847a5e 	fsts	s14, [r4, #376]
  4d0d0c:	ee667aa7 	fmuls	s15, s13, s15
  4d0d10:	ed846a60 	fsts	s12, [r4, #384]
  4d0d14:	edc47a5f 	fsts	s15, [r4, #380]
  4d0d18:	ecbd8b02 	vldmia	sp!, {d8}
  4d0d1c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4d0d20:	00000000 	.word	0x00000000
