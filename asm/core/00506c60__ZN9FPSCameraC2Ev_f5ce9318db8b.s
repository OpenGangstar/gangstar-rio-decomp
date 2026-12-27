/* _ZN9FPSCameraC2Ev
 * FPSCamera::FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22228
 * Address: 0x00506c60  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22228
 * Status: analysis listing
 */

00506c60 <_ZN9FPSCameraC2Ev>:
  506c60:	e92d4070 	push	{r4, r5, r6, lr}
  506c64:	ed2d8b02 	vstmdb	sp!, {d8}
  506c68:	e3a01000 	mov	r1, #0	; 0x0
  506c6c:	ed9f8a1f 	flds	s16, [pc, #124]
  506c70:	e59f6084 	ldr	r6, [pc, #132]	; 506cfc <_ZN9FPSCameraC2Ev+0x9c>
  506c74:	e1a04000 	mov	r4, r0
  506c78:	ebffe840 	bl	500d80 <_ZN6CameraC2EPNS_6LookAtE>
  506c7c:	e59f307c 	ldr	r3, [pc, #124]	; 506d00 <_ZN9FPSCameraC2Ev+0xa0>
  506c80:	e08f6006 	add	r6, pc, r6
  506c84:	e3a05000 	mov	r5, #0	; 0x0
  506c88:	e1a00004 	mov	r0, r4
  506c8c:	e584504c 	str	r5, [r4, #76]
  506c90:	e7963003 	ldr	r3, [r6, r3]
  506c94:	ed848a19 	fsts	s16, [r4, #100]
  506c98:	e5845050 	str	r5, [r4, #80]
  506c9c:	ed848a1a 	fsts	s16, [r4, #104]
  506ca0:	e2833008 	add	r3, r3, #8	; 0x8
  506ca4:	e5845054 	str	r5, [r4, #84]
  506ca8:	e5843000 	str	r3, [r4]
  506cac:	ed848a1b 	fsts	s16, [r4, #108]
  506cb0:	e5845058 	str	r5, [r4, #88]
  506cb4:	ed848a1c 	fsts	s16, [r4, #112]
  506cb8:	e584505c 	str	r5, [r4, #92]
  506cbc:	eddf7a0c 	flds	s15, [pc, #48]
  506cc0:	e5845060 	str	r5, [r4, #96]
  506cc4:	edc47a1d 	fsts	s15, [r4, #116]
  506cc8:	e1a01005 	mov	r1, r5
  506ccc:	eddf7a09 	flds	s15, [pc, #36]
  506cd0:	e1a02005 	mov	r2, r5
  506cd4:	edc47a1e 	fsts	s15, [r4, #120]
  506cd8:	eb000053 	bl	506e2c <_ZN9FPSCamera4initEP11LevelObjecti>
  506cdc:	ed848a12 	fsts	s16, [r4, #72]
  506ce0:	e5c45020 	strb	r5, [r4, #32]
  506ce4:	e1a00004 	mov	r0, r4
  506ce8:	ecbd8b02 	vldmia	sp!, {d8}
  506cec:	e8bd8070 	pop	{r4, r5, r6, pc}
  506cf0:	00000000 	.word	0x00000000
  506cf4:	42480000 	.word	0x42480000
  506cf8:	3dcccccd 	.word	0x3dcccccd
  506cfc:	0097e824 	.word	0x0097e824
  506d00:	00003fa8 	.word	0x00003fa8
