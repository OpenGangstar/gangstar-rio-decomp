/* _ZN3Car12CreateWheelsEP13Box2DUserInfo
 * Car::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28539
 * Address: 0x004dfcb4  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 28539
 * Status: analysis listing
 */

004dfcb4 <_ZN3Car12CreateWheelsEP13Box2DUserInfo>:
  4dfcb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4dfcb8:	ed2d8b02 	vstmdb	sp!, {d8}
  4dfcbc:	e59042e0 	ldr	r4, [r0, #736]
  4dfcc0:	e1a05000 	mov	r5, r0
  4dfcc4:	e5943000 	ldr	r3, [r4]
  4dfcc8:	e3530000 	cmp	r3, #0	; 0x0
  4dfccc:	0a000038 	beq	4dfdb4 <_ZN3Car12CreateWheelsEP13Box2DUserInfo+0x100>
  4dfcd0:	e1a00003 	mov	r0, r3
  4dfcd4:	e5933000 	ldr	r3, [r3]
  4dfcd8:	e1a0e00f 	mov	lr, pc
  4dfcdc:	e593f0a4 	ldr	pc, [r3, #164]
  4dfce0:	e2846050 	add	r6, r4, #80	; 0x50
  4dfce4:	ed9f8a34 	flds	s16, [pc, #208]
  4dfce8:	e28480a0 	add	r8, r4, #160	; 0xa0
  4dfcec:	e28470f0 	add	r7, r4, #240	; 0xf0
  4dfcf0:	ed907a00 	flds	s14, [r0]
  4dfcf4:	eef16a47 	fnegs	s13, s14
  4dfcf8:	edd07a01 	flds	s15, [r0, #4]
  4dfcfc:	ed847a06 	fsts	s14, [r4, #24]
  4dfd00:	edc47a07 	fsts	s15, [r4, #28]
  4dfd04:	ed848a08 	fsts	s16, [r4, #32]
  4dfd08:	edc67a07 	fsts	s15, [r6, #28]
  4dfd0c:	ed868a08 	fsts	s16, [r6, #32]
  4dfd10:	edc66a06 	fsts	s13, [r6, #24]
  4dfd14:	e59532e0 	ldr	r3, [r5, #736]
  4dfd18:	e59330a0 	ldr	r3, [r3, #160]
  4dfd1c:	e1a00003 	mov	r0, r3
  4dfd20:	e5933000 	ldr	r3, [r3]
  4dfd24:	e1a0e00f 	mov	lr, pc
  4dfd28:	e593f0a4 	ldr	pc, [r3, #164]
  4dfd2c:	eef72a00 	fconsts	s5, #112
  4dfd30:	edd06a00 	flds	s13, [r0]
  4dfd34:	eeb16a66 	fnegs	s12, s13
  4dfd38:	edd07a01 	flds	s15, [r0, #4]
  4dfd3c:	ed888a08 	fsts	s16, [r8, #32]
  4dfd40:	edc86a06 	fsts	s13, [r8, #24]
  4dfd44:	edc87a07 	fsts	s15, [r8, #28]
  4dfd48:	ed878a08 	fsts	s16, [r7, #32]
  4dfd4c:	edc77a07 	fsts	s15, [r7, #28]
  4dfd50:	ed876a06 	fsts	s12, [r7, #24]
  4dfd54:	ed957ab7 	flds	s14, [r5, #732]
  4dfd58:	eeb87ac7 	fsitos	s14, s14
  4dfd5c:	ed944a08 	flds	s8, [r4, #32]
  4dfd60:	edd65a08 	flds	s11, [r6, #32]
  4dfd64:	ed943a06 	flds	s6, [r4, #24]
  4dfd68:	edd43a07 	flds	s7, [r4, #28]
  4dfd6c:	edd64a06 	flds	s9, [r6, #24]
  4dfd70:	ed965a07 	flds	s10, [r6, #28]
  4dfd74:	ee827a87 	fdivs	s14, s5, s14
  4dfd78:	ee734a24 	fadds	s9, s6, s9
  4dfd7c:	ee335a85 	fadds	s10, s7, s10
  4dfd80:	ee745a25 	fadds	s11, s8, s11
  4dfd84:	ee746aa6 	fadds	s13, s9, s13
  4dfd88:	ee755a88 	fadds	s11, s11, s16
  4dfd8c:	ee355a27 	fadds	s10, s10, s15
  4dfd90:	ee366a26 	fadds	s12, s12, s13
  4dfd94:	ee777a85 	fadds	s15, s15, s10
  4dfd98:	ee358a88 	fadds	s16, s11, s16
  4dfd9c:	ee666a07 	fmuls	s13, s12, s14
  4dfda0:	ee685a07 	fmuls	s11, s16, s14
  4dfda4:	edc56a5e 	fsts	s13, [r5, #376]
  4dfda8:	ee677a87 	fmuls	s15, s15, s14
  4dfdac:	edc55a60 	fsts	s11, [r5, #384]
  4dfdb0:	edc57a5f 	fsts	s15, [r5, #380]
  4dfdb4:	ecbd8b02 	vldmia	sp!, {d8}
  4dfdb8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4dfdbc:	00000000 	.word	0x00000000
