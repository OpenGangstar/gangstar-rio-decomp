/* _ZN9FPSCamera7onShootEv
 * FPSCamera::onShoot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10120
 * Address: 0x00507f2c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10120
 * Status: analysis listing
 */

00507f2c <_ZN9FPSCamera7onShootEv>:
  507f2c:	e92d4070 	push	{r4, r5, r6, lr}
  507f30:	e59f4070 	ldr	r4, [pc, #112]	; 507fa8 <_ZN9FPSCamera7onShootEv+0x7c>
  507f34:	e59f3070 	ldr	r3, [pc, #112]	; 507fac <_ZN9FPSCamera7onShootEv+0x80>
  507f38:	e1a05000 	mov	r5, r0
  507f3c:	e08f4004 	add	r4, pc, r4
  507f40:	e7946003 	ldr	r6, [r4, r3]
  507f44:	edd67a00 	flds	s15, [r6]
  507f48:	edc07a1a 	fsts	s15, [r0, #104]
  507f4c:	ebf9a565 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  507f50:	eebf7a00 	fconsts	s14, #240
  507f54:	e59f3054 	ldr	r3, [pc, #84]	; 507fb0 <_ZN9FPSCamera7onShootEv+0x84>
  507f58:	e59f2054 	ldr	r2, [pc, #84]	; 507fb4 <_ZN9FPSCamera7onShootEv+0x88>
  507f5c:	e7943003 	ldr	r3, [r4, r3]
  507f60:	edd37a00 	flds	s15, [r3]
  507f64:	e7941002 	ldr	r1, [r4, r2]
  507f68:	e59f2048 	ldr	r2, [pc, #72]	; 507fb8 <_ZN9FPSCamera7onShootEv+0x8c>
  507f6c:	e7942002 	ldr	r2, [r4, r2]
  507f70:	eef76a00 	fconsts	s13, #112
  507f74:	e3100001 	tst	r0, #1	; 0x1
  507f78:	1eb07a66 	fcpysne	s14, s13
  507f7c:	ee677a27 	fmuls	s15, s14, s15
  507f80:	edc57a19 	fsts	s15, [r5, #100]
  507f84:	ed967a00 	flds	s14, [r6]
  507f88:	edd17a00 	flds	s15, [r1]
  507f8c:	ee677a67 	fnmuls	s15, s14, s15
  507f90:	edc57a1c 	fsts	s15, [r5, #112]
  507f94:	ed937a00 	flds	s14, [r3]
  507f98:	edd27a00 	flds	s15, [r2]
  507f9c:	ee677a67 	fnmuls	s15, s14, s15
  507fa0:	edc57a1b 	fsts	s15, [r5, #108]
  507fa4:	e8bd8070 	pop	{r4, r5, r6, pc}
  507fa8:	0097d568 	.word	0x0097d568
  507fac:	00001d04 	.word	0x00001d04
  507fb0:	00001414 	.word	0x00001414
  507fb4:	000025f8 	.word	0x000025f8
  507fb8:	00002ea8 	.word	0x00002ea8
