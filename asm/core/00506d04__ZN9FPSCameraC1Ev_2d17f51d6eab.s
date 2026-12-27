/* _ZN9FPSCameraC1Ev
 * FPSCamera::FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33348
 * Address: 0x00506d04  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33348
 * Status: analysis listing
 */

00506d04 <_ZN9FPSCameraC1Ev>:
  506d04:	e92d4070 	push	{r4, r5, r6, lr}
  506d08:	ed2d8b02 	vstmdb	sp!, {d8}
  506d0c:	e3a01000 	mov	r1, #0	; 0x0
  506d10:	ed9f8a1f 	flds	s16, [pc, #124]
  506d14:	e59f6084 	ldr	r6, [pc, #132]	; 506da0 <_ZN9FPSCameraC1Ev+0x9c>
  506d18:	e1a04000 	mov	r4, r0
  506d1c:	ebffe817 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  506d20:	e59f307c 	ldr	r3, [pc, #124]	; 506da4 <_ZN9FPSCameraC1Ev+0xa0>
  506d24:	e08f6006 	add	r6, pc, r6
  506d28:	e3a05000 	mov	r5, #0	; 0x0
  506d2c:	e1a00004 	mov	r0, r4
  506d30:	e584504c 	str	r5, [r4, #76]
  506d34:	e7963003 	ldr	r3, [r6, r3]
  506d38:	ed848a19 	fsts	s16, [r4, #100]
  506d3c:	e5845050 	str	r5, [r4, #80]
  506d40:	ed848a1a 	fsts	s16, [r4, #104]
  506d44:	e2833008 	add	r3, r3, #8	; 0x8
  506d48:	e5845054 	str	r5, [r4, #84]
  506d4c:	e5843000 	str	r3, [r4]
  506d50:	ed848a1b 	fsts	s16, [r4, #108]
  506d54:	e5845058 	str	r5, [r4, #88]
  506d58:	ed848a1c 	fsts	s16, [r4, #112]
  506d5c:	e584505c 	str	r5, [r4, #92]
  506d60:	eddf7a0c 	flds	s15, [pc, #48]
  506d64:	e5845060 	str	r5, [r4, #96]
  506d68:	edc47a1d 	fsts	s15, [r4, #116]
  506d6c:	e1a01005 	mov	r1, r5
  506d70:	eddf7a09 	flds	s15, [pc, #36]
  506d74:	e1a02005 	mov	r2, r5
  506d78:	edc47a1e 	fsts	s15, [r4, #120]
  506d7c:	eb00002a 	bl	506e2c <_ZN9FPSCamera4initEP11LevelObjecti>
  506d80:	ed848a12 	fsts	s16, [r4, #72]
  506d84:	e5c45020 	strb	r5, [r4, #32]
  506d88:	e1a00004 	mov	r0, r4
  506d8c:	ecbd8b02 	vldmia	sp!, {d8}
  506d90:	e8bd8070 	pop	{r4, r5, r6, pc}
  506d94:	00000000 	.word	0x00000000
  506d98:	42480000 	.word	0x42480000
  506d9c:	3dcccccd 	.word	0x3dcccccd
  506da0:	0097e780 	.word	0x0097e780
  506da4:	00003fa8 	.word	0x00003fa8
