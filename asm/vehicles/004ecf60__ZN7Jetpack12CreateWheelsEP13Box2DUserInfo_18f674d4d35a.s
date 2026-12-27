/* _ZN7Jetpack12CreateWheelsEP13Box2DUserInfo
 * Jetpack::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5534
 * Address: 0x004ecf60  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 5534
 * Status: analysis listing
 */

004ecf60 <_ZN7Jetpack12CreateWheelsEP13Box2DUserInfo>:
  4ecf60:	e92d4070 	push	{r4, r5, r6, lr}
  4ecf64:	e59052e0 	ldr	r5, [r0, #736]
  4ecf68:	e1a04000 	mov	r4, r0
  4ecf6c:	e5953000 	ldr	r3, [r5]
  4ecf70:	e3530000 	cmp	r3, #0	; 0x0
  4ecf74:	08bd8070 	popeq	{r4, r5, r6, pc}
  4ecf78:	e1a00003 	mov	r0, r3
  4ecf7c:	e5933000 	ldr	r3, [r3]
  4ecf80:	e1a0e00f 	mov	lr, pc
  4ecf84:	e593f0a4 	ldr	pc, [r3, #164]
  4ecf88:	eef75a00 	fconsts	s11, #112
  4ecf8c:	edd06a02 	flds	s13, [r0, #8]
  4ecf90:	ed907a00 	flds	s14, [r0]
  4ecf94:	edd07a01 	flds	s15, [r0, #4]
  4ecf98:	edc56a08 	fsts	s13, [r5, #32]
  4ecf9c:	edc57a07 	fsts	s15, [r5, #28]
  4ecfa0:	ed857a06 	fsts	s14, [r5, #24]
  4ecfa4:	eddf7a0f 	flds	s15, [pc, #60]
  4ecfa8:	e59432e0 	ldr	r3, [r4, #736]
  4ecfac:	edc37a08 	fsts	s15, [r3, #32]
  4ecfb0:	edd47ab7 	flds	s15, [r4, #732]
  4ecfb4:	eef87ae7 	fsitos	s15, s15
  4ecfb8:	e59432e0 	ldr	r3, [r4, #736]
  4ecfbc:	ed936a08 	flds	s12, [r3, #32]
  4ecfc0:	ed937a06 	flds	s14, [r3, #24]
  4ecfc4:	edd36a07 	flds	s13, [r3, #28]
  4ecfc8:	eec57aa7 	fdivs	s15, s11, s15
  4ecfcc:	ee266a27 	fmuls	s12, s12, s15
  4ecfd0:	ee277a27 	fmuls	s14, s14, s15
  4ecfd4:	ed846a60 	fsts	s12, [r4, #384]
  4ecfd8:	ee667aa7 	fmuls	s15, s13, s15
  4ecfdc:	ed847a5e 	fsts	s14, [r4, #376]
  4ecfe0:	edc47a5f 	fsts	s15, [r4, #380]
  4ecfe4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ecfe8:	00000000 	.word	0x00000000
