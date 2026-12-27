/* _ZN3Car17ResetBodyPositionEv
 * Car::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34494
 * Address: 0x004dfdc0  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 34494
 * Status: analysis listing
 */

004dfdc0 <_ZN3Car17ResetBodyPositionEv>:
  4dfdc0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4dfdc4:	ed2d8b02 	vstmdb	sp!, {d8}
  4dfdc8:	e24dd048 	sub	sp, sp, #72	; 0x48
  4dfdcc:	e1a04000 	mov	r4, r0
  4dfdd0:	ebfbb107 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4dfdd4:	e3500000 	cmp	r0, #0	; 0x0
  4dfdd8:	0a00007d 	beq	4dffd4 <_ZN3Car17ResetBodyPositionEv+0x214>
  4dfddc:	eddf7a89 	flds	s15, [pc, #548]
  4dfde0:	e1a00004 	mov	r0, r4
  4dfde4:	edcd7a0f 	fsts	s15, [sp, #60]
  4dfde8:	edcd7a0d 	fsts	s15, [sp, #52]
  4dfdec:	edcd7a0e 	fsts	s15, [sp, #56]
  4dfdf0:	e5943000 	ldr	r3, [r4]
  4dfdf4:	e1a0e00f 	mov	lr, pc
  4dfdf8:	e593f070 	ldr	pc, [r3, #112]
  4dfdfc:	e28d1034 	add	r1, sp, #52	; 0x34
  4dfe00:	ebff0db4 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4dfe04:	e5943000 	ldr	r3, [r4]
  4dfe08:	e28d0028 	add	r0, sp, #40	; 0x28
  4dfe0c:	e1a01004 	mov	r1, r4
  4dfe10:	e5945184 	ldr	r5, [r4, #388]
  4dfe14:	e1a0e00f 	mov	lr, pc
  4dfe18:	e593f06c 	ldr	pc, [r3, #108]
  4dfe1c:	e5943024 	ldr	r3, [r4, #36]
  4dfe20:	eddf7a79 	flds	s15, [pc, #484]
  4dfe24:	ed9d7a0c 	flds	s14, [sp, #48]
  4dfe28:	ee878a27 	fdivs	s16, s14, s15
  4dfe2c:	e3530000 	cmp	r3, #0	; 0x0
  4dfe30:	0a00006a 	beq	4dffe0 <_ZN3Car17ResetBodyPositionEv+0x220>
  4dfe34:	e1a00003 	mov	r0, r3
  4dfe38:	e5933000 	ldr	r3, [r3]
  4dfe3c:	e1a0e00f 	mov	lr, pc
  4dfe40:	e593f050 	ldr	pc, [r3, #80]
  4dfe44:	e28d201c 	add	r2, sp, #28	; 0x1c
  4dfe48:	ee181a10 	fmrs	r1, s16
  4dfe4c:	eddf8a6e 	flds	s17, [pc, #440]
  4dfe50:	e1a03000 	mov	r3, r0
  4dfe54:	e1a00005 	mov	r0, r5
  4dfe58:	edd36a08 	flds	s13, [r3, #32]
  4dfe5c:	ed937a09 	flds	s14, [r3, #36]
  4dfe60:	edd37a0a 	flds	s15, [r3, #40]
  4dfe64:	edcd6a07 	fsts	s13, [sp, #28]
  4dfe68:	ed8d7a08 	fsts	s14, [sp, #32]
  4dfe6c:	edcd7a09 	fsts	s15, [sp, #36]
  4dfe70:	eb12281c 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4dfe74:	e28d0010 	add	r0, sp, #16	; 0x10
  4dfe78:	e1a01004 	mov	r1, r4
  4dfe7c:	e5943000 	ldr	r3, [r4]
  4dfe80:	e5945184 	ldr	r5, [r4, #388]
  4dfe84:	e1a0e00f 	mov	lr, pc
  4dfe88:	e593f06c 	ldr	pc, [r3, #108]
  4dfe8c:	e5943000 	ldr	r3, [r4]
  4dfe90:	e28d0004 	add	r0, sp, #4	; 0x4
  4dfe94:	e1a01004 	mov	r1, r4
  4dfe98:	eddd7a04 	flds	s15, [sp, #16]
  4dfe9c:	ee878aa8 	fdivs	s16, s15, s17
  4dfea0:	e1a0e00f 	mov	lr, pc
  4dfea4:	e593f06c 	ldr	pc, [r3, #108]
  4dfea8:	eddd7a02 	flds	s15, [sp, #8]
  4dfeac:	ed9f7a57 	flds	s14, [pc, #348]
  4dfeb0:	eddd6a0f 	flds	s13, [sp, #60]
  4dfeb4:	e1a00005 	mov	r0, r5
  4dfeb8:	e28d1040 	add	r1, sp, #64	; 0x40
  4dfebc:	eec77aa8 	fdivs	s15, s15, s17
  4dfec0:	ed8d8a10 	fsts	s16, [sp, #64]
  4dfec4:	ee266a87 	fmuls	s12, s13, s14
  4dfec8:	edcd7a11 	fsts	s15, [sp, #68]
  4dfecc:	ee162a10 	fmrs	r2, s12
  4dfed0:	eb122862 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4dfed4:	e1a00004 	mov	r0, r4
  4dfed8:	eb0529ec 	bl	62a690 <_ZN7Vehicle16resetPreviousPosEv>
  4dfedc:	e59452e0 	ldr	r5, [r4, #736]
  4dfee0:	e5953000 	ldr	r3, [r5]
  4dfee4:	e3530000 	cmp	r3, #0	; 0x0
  4dfee8:	0a000036 	beq	4dffc8 <_ZN3Car17ResetBodyPositionEv+0x208>
  4dfeec:	e1a00003 	mov	r0, r3
  4dfef0:	e5933000 	ldr	r3, [r3]
  4dfef4:	e1a0e00f 	mov	lr, pc
  4dfef8:	e593f0a4 	ldr	pc, [r3, #164]
  4dfefc:	e2856050 	add	r6, r5, #80	; 0x50
  4dff00:	ed9f8a40 	flds	s16, [pc, #256]
  4dff04:	e28570a0 	add	r7, r5, #160	; 0xa0
  4dff08:	e28580f0 	add	r8, r5, #240	; 0xf0
  4dff0c:	edd07a00 	flds	s15, [r0]
  4dff10:	eeb17a67 	fnegs	s14, s15
  4dff14:	edc57a06 	fsts	s15, [r5, #24]
  4dff18:	edd07a01 	flds	s15, [r0, #4]
  4dff1c:	ed858a08 	fsts	s16, [r5, #32]
  4dff20:	edc57a07 	fsts	s15, [r5, #28]
  4dff24:	edc67a07 	fsts	s15, [r6, #28]
  4dff28:	ed868a08 	fsts	s16, [r6, #32]
  4dff2c:	ed867a06 	fsts	s14, [r6, #24]
  4dff30:	e59432e0 	ldr	r3, [r4, #736]
  4dff34:	e59330a0 	ldr	r3, [r3, #160]
  4dff38:	e1a00003 	mov	r0, r3
  4dff3c:	e5933000 	ldr	r3, [r3]
  4dff40:	e1a0e00f 	mov	lr, pc
  4dff44:	e593f0a4 	ldr	pc, [r3, #164]
  4dff48:	edd07a00 	flds	s15, [r0]
  4dff4c:	eeb17a67 	fnegs	s14, s15
  4dff50:	edc77a06 	fsts	s15, [r7, #24]
  4dff54:	edd07a01 	flds	s15, [r0, #4]
  4dff58:	ed878a08 	fsts	s16, [r7, #32]
  4dff5c:	edc77a07 	fsts	s15, [r7, #28]
  4dff60:	ed888a08 	fsts	s16, [r8, #32]
  4dff64:	edc87a07 	fsts	s15, [r8, #28]
  4dff68:	ed887a06 	fsts	s14, [r8, #24]
  4dff6c:	edd66a08 	flds	s13, [r6, #32]
  4dff70:	ed956a08 	flds	s12, [r5, #32]
  4dff74:	ed954a06 	flds	s8, [r5, #24]
  4dff78:	edd54a07 	flds	s9, [r5, #28]
  4dff7c:	edd65a07 	flds	s11, [r6, #28]
  4dff80:	ee366a26 	fadds	s12, s12, s13
  4dff84:	edd66a06 	flds	s13, [r6, #24]
  4dff88:	ed975a06 	flds	s10, [r7, #24]
  4dff8c:	ee746a26 	fadds	s13, s8, s13
  4dff90:	ee745aa5 	fadds	s11, s9, s11
  4dff94:	ee366a08 	fadds	s12, s12, s16
  4dff98:	ee766a85 	fadds	s13, s13, s10
  4dff9c:	ee755aa7 	fadds	s11, s11, s15
  4dffa0:	ee776a26 	fadds	s13, s14, s13
  4dffa4:	ee777aa5 	fadds	s15, s15, s11
  4dffa8:	eeb57a00 	fconsts	s14, #80
  4dffac:	ee368a08 	fadds	s16, s12, s16
  4dffb0:	ee666a87 	fmuls	s13, s13, s14
  4dffb4:	ee286a07 	fmuls	s12, s16, s14
  4dffb8:	edc46a5e 	fsts	s13, [r4, #376]
  4dffbc:	ee677a87 	fmuls	s15, s15, s14
  4dffc0:	ed846a60 	fsts	s12, [r4, #384]
  4dffc4:	edc47a5f 	fsts	s15, [r4, #380]
  4dffc8:	eddf7a11 	flds	s15, [pc, #68]
  4dffcc:	ee173a90 	fmrs	r3, s15
  4dffd0:	e58436d4 	str	r3, [r4, #1748]
  4dffd4:	e28dd048 	add	sp, sp, #72	; 0x48
  4dffd8:	ecbd8b02 	vldmia	sp!, {d8}
  4dffdc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4dffe0:	e59f0030 	ldr	r0, [pc, #48]	; 4e0018 <_ZN3Car17ResetBodyPositionEv+0x258>
  4dffe4:	e3a010a6 	mov	r1, #166	; 0xa6
  4dffe8:	e59f202c 	ldr	r2, [pc, #44]	; 4e001c <_ZN3Car17ResetBodyPositionEv+0x25c>
  4dffec:	e59f302c 	ldr	r3, [pc, #44]	; 4e0020 <_ZN3Car17ResetBodyPositionEv+0x260>
  4dfff0:	e08f0000 	add	r0, pc, r0
  4dfff4:	e08f2002 	add	r2, pc, r2
  4dfff8:	e08f3003 	add	r3, pc, r3
  4dfffc:	ebfa44df 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e0000:	e5943024 	ldr	r3, [r4, #36]
  4e0004:	eaffff8a 	b	4dfe34 <_ZN3Car17ResetBodyPositionEv+0x74>
  4e0008:	00000000 	.word	0x00000000
  4e000c:	42c80000 	.word	0x42c80000
  4e0010:	3c8efa35 	.word	0x3c8efa35
  4e0014:	447a0000 	.word	0x447a0000
  4e0018:	00849da4 	.word	0x00849da4
  4e001c:	00864a8c 	.word	0x00864a8c
  4e0020:	00849dd8 	.word	0x00849dd8
