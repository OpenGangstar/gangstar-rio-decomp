/* _ZN4Moto12CreateWheelsEP13Box2DUserInfo
 * Moto::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4547
 * Address: 0x004f1d4c  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 4547
 * Status: analysis listing
 */

004f1d4c <_ZN4Moto12CreateWheelsEP13Box2DUserInfo>:
  4f1d4c:	e92d4070 	push	{r4, r5, r6, lr}
  4f1d50:	ed2d8b02 	vstmdb	sp!, {d8}
  4f1d54:	e59052e0 	ldr	r5, [r0, #736]
  4f1d58:	e1a04000 	mov	r4, r0
  4f1d5c:	e5953000 	ldr	r3, [r5]
  4f1d60:	e3530000 	cmp	r3, #0	; 0x0
  4f1d64:	0a000030 	beq	4f1e2c <_ZN4Moto12CreateWheelsEP13Box2DUserInfo+0xe0>
  4f1d68:	e1a00003 	mov	r0, r3
  4f1d6c:	e5933000 	ldr	r3, [r3]
  4f1d70:	e1a0e00f 	mov	lr, pc
  4f1d74:	e593f0a4 	ldr	pc, [r3, #164]
  4f1d78:	ed9f8a2d 	flds	s16, [pc, #180]
  4f1d7c:	edd06a02 	flds	s13, [r0, #8]
  4f1d80:	ed907a00 	flds	s14, [r0]
  4f1d84:	edd07a01 	flds	s15, [r0, #4]
  4f1d88:	edc56a08 	fsts	s13, [r5, #32]
  4f1d8c:	ed857a06 	fsts	s14, [r5, #24]
  4f1d90:	edc57a07 	fsts	s15, [r5, #28]
  4f1d94:	e59432e0 	ldr	r3, [r4, #736]
  4f1d98:	ed838a08 	fsts	s16, [r3, #32]
  4f1d9c:	e59432e0 	ldr	r3, [r4, #736]
  4f1da0:	e2835050 	add	r5, r3, #80	; 0x50
  4f1da4:	e5933050 	ldr	r3, [r3, #80]
  4f1da8:	e1a00003 	mov	r0, r3
  4f1dac:	e5933000 	ldr	r3, [r3]
  4f1db0:	e1a0e00f 	mov	lr, pc
  4f1db4:	e593f0a4 	ldr	pc, [r3, #164]
  4f1db8:	eeb74a00 	fconsts	s8, #112
  4f1dbc:	edd06a02 	flds	s13, [r0, #8]
  4f1dc0:	ed907a00 	flds	s14, [r0]
  4f1dc4:	edd07a01 	flds	s15, [r0, #4]
  4f1dc8:	edc56a08 	fsts	s13, [r5, #32]
  4f1dcc:	ed857a06 	fsts	s14, [r5, #24]
  4f1dd0:	edc57a07 	fsts	s15, [r5, #28]
  4f1dd4:	e59432e0 	ldr	r3, [r4, #736]
  4f1dd8:	ed838a1c 	fsts	s16, [r3, #112]
  4f1ddc:	edd47ab7 	flds	s15, [r4, #732]
  4f1de0:	eef87ae7 	fsitos	s15, s15
  4f1de4:	e59432e0 	ldr	r3, [r4, #736]
  4f1de8:	edd35a08 	flds	s11, [r3, #32]
  4f1dec:	edd34a06 	flds	s9, [r3, #24]
  4f1df0:	ed935a07 	flds	s10, [r3, #28]
  4f1df4:	e2833050 	add	r3, r3, #80	; 0x50
  4f1df8:	ed936a08 	flds	s12, [r3, #32]
  4f1dfc:	ed937a06 	flds	s14, [r3, #24]
  4f1e00:	edd36a07 	flds	s13, [r3, #28]
  4f1e04:	eec47a27 	fdivs	s15, s8, s15
  4f1e08:	ee347a87 	fadds	s14, s9, s14
  4f1e0c:	ee756a26 	fadds	s13, s10, s13
  4f1e10:	ee356a86 	fadds	s12, s11, s12
  4f1e14:	ee277a27 	fmuls	s14, s14, s15
  4f1e18:	ee266a27 	fmuls	s12, s12, s15
  4f1e1c:	ed847a5e 	fsts	s14, [r4, #376]
  4f1e20:	ee667aa7 	fmuls	s15, s13, s15
  4f1e24:	ed846a60 	fsts	s12, [r4, #384]
  4f1e28:	edc47a5f 	fsts	s15, [r4, #380]
  4f1e2c:	ecbd8b02 	vldmia	sp!, {d8}
  4f1e30:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f1e34:	00000000 	.word	0x00000000
