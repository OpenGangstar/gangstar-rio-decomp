/* _ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE
 * CameraManager::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12203
 * Address: 0x00503dfc  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 12203
 * Status: analysis listing
 */

00503dfc <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE>:
  503dfc:	e59f31b0 	ldr	r3, [pc, #432]	; 503fb4 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x1b8>
  503e00:	e92d4030 	push	{r4, r5, lr}
  503e04:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  503e08:	e79f3003 	ldr	r3, [pc, r3]
  503e0c:	e24dd034 	sub	sp, sp, #52	; 0x34
  503e10:	e1a04000 	mov	r4, r0
  503e14:	e5933000 	ldr	r3, [r3]
  503e18:	e28d0024 	add	r0, sp, #36	; 0x24
  503e1c:	e1a01003 	mov	r1, r3
  503e20:	e5933000 	ldr	r3, [r3]
  503e24:	e1a0e00f 	mov	lr, pc
  503e28:	e593f06c 	ldr	pc, [r3, #108]
  503e2c:	e5943004 	ldr	r3, [r4, #4]
  503e30:	e1a00003 	mov	r0, r3
  503e34:	e5933000 	ldr	r3, [r3]
  503e38:	e1a0e00f 	mov	lr, pc
  503e3c:	e593f0a4 	ldr	pc, [r3, #164]
  503e40:	e5943004 	ldr	r3, [r4, #4]
  503e44:	e1a00003 	mov	r0, r3
  503e48:	e5933000 	ldr	r3, [r3]
  503e4c:	e1a0e00f 	mov	lr, pc
  503e50:	e593f104 	ldr	pc, [r3, #260]
  503e54:	e5943004 	ldr	r3, [r4, #4]
  503e58:	e1a05000 	mov	r5, r0
  503e5c:	e1a00003 	mov	r0, r3
  503e60:	e5933000 	ldr	r3, [r3]
  503e64:	e1a0e00f 	mov	lr, pc
  503e68:	e593f0a4 	ldr	pc, [r3, #164]
  503e6c:	edd58a01 	flds	s17, [r5, #4]
  503e70:	ed958a00 	flds	s16, [r5]
  503e74:	ed9f7a4b 	flds	s14, [pc, #300]
  503e78:	edd07a01 	flds	s15, [r0, #4]
  503e7c:	ee788ae7 	fsubs	s17, s17, s15
  503e80:	edd06a00 	flds	s13, [r0]
  503e84:	ee687aa8 	fmuls	s15, s17, s17
  503e88:	ee388a66 	fsubs	s16, s16, s13
  503e8c:	ee487a08 	fmacs	s15, s16, s16
  503e90:	ee777a87 	fadds	s15, s15, s14
  503e94:	eef47a47 	fcmps	s15, s14
  503e98:	eef1fa10 	fmstat
  503e9c:	0eb05a47 	fcpyseq	s10, s14
  503ea0:	1a00002b 	bne	503f54 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x158>
  503ea4:	ed9f6a40 	flds	s12, [pc, #256]
  503ea8:	eddd5a0b 	flds	s11, [sp, #44]
  503eac:	ee757a86 	fadds	s15, s11, s12
  503eb0:	eddd6a09 	flds	s13, [sp, #36]
  503eb4:	ed9f9a3d 	flds	s18, [pc, #244]
  503eb8:	ed9d7a0a 	flds	s14, [sp, #40]
  503ebc:	edcd6a06 	fsts	s13, [sp, #24]
  503ec0:	ed8d7a07 	fsts	s14, [sp, #28]
  503ec4:	e3a02000 	mov	r2, #0	; 0x0
  503ec8:	e28d4018 	add	r4, sp, #24	; 0x18
  503ecc:	e7c7201f 	bfc	r2, #0, #8
  503ed0:	e1a00004 	mov	r0, r4
  503ed4:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  503ed8:	e28d100c 	add	r1, sp, #12	; 0xc
  503edc:	e7d7281f 	bfc	r2, #16, #8
  503ee0:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  503ee4:	ee486a09 	fmacs	s13, s16, s18
  503ee8:	edcd7a08 	fsts	s15, [sp, #32]
  503eec:	ee087a89 	fmacs	s14, s17, s18
  503ef0:	edcd6a03 	fsts	s13, [sp, #12]
  503ef4:	ee457a09 	fmacs	s15, s10, s18
  503ef8:	ed8d7a04 	fsts	s14, [sp, #16]
  503efc:	edcd7a05 	fsts	s15, [sp, #20]
  503f00:	ebfabd3f 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  503f04:	eddf7a27 	flds	s15, [pc, #156]
  503f08:	ed9d7a06 	flds	s14, [sp, #24]
  503f0c:	ee377a27 	fadds	s14, s14, s15
  503f10:	eddd6a07 	flds	s13, [sp, #28]
  503f14:	e3a020ff 	mov	r2, #255	; 0xff
  503f18:	e1a00004 	mov	r0, r4
  503f1c:	e7cf241f 	bfc	r2, #8, #8
  503f20:	e1a0100d 	mov	r1, sp
  503f24:	e7d7281f 	bfc	r2, #16, #8
  503f28:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  503f2c:	ee767aa7 	fadds	s15, s13, s15
  503f30:	ed8d7a00 	fsts	s14, [sp]
  503f34:	ed9d7a08 	flds	s14, [sp, #32]
  503f38:	ee379a09 	fadds	s18, s14, s18
  503f3c:	edcd7a01 	fsts	s15, [sp, #4]
  503f40:	ed8d9a02 	fsts	s18, [sp, #8]
  503f44:	ebfabd2e 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  503f48:	e28dd034 	add	sp, sp, #52	; 0x34
  503f4c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  503f50:	e8bd8030 	pop	{r4, r5, pc}
  503f54:	eeb17ae7 	fsqrts	s14, s15
  503f58:	eeb47a47 	fcmps	s14, s14
  503f5c:	eef1fa10 	fmstat
  503f60:	1a000006 	bne	503f80 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x184>
  503f64:	eef77a00 	fconsts	s15, #112
  503f68:	eec77a87 	fdivs	s15, s15, s14
  503f6c:	ed9f7a0d 	flds	s14, [pc, #52]
  503f70:	ee288a27 	fmuls	s16, s16, s15
  503f74:	ee275a87 	fmuls	s10, s15, s14
  503f78:	ee688aa7 	fmuls	s17, s17, s15
  503f7c:	eaffffc8 	b	503ea4 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0xa8>
  503f80:	ee170a90 	fmrs	r0, s15
  503f84:	ebf9b227 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  503f88:	eef77a00 	fconsts	s15, #112
  503f8c:	ee070a10 	fmsr	s14, r0
  503f90:	eec77a87 	fdivs	s15, s15, s14
  503f94:	ed9f7a03 	flds	s14, [pc, #12]
  503f98:	ee288a27 	fmuls	s16, s16, s15
  503f9c:	ee275a87 	fmuls	s10, s15, s14
  503fa0:	ee688aa7 	fmuls	s17, s17, s15
  503fa4:	eaffffbe 	b	503ea4 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0xa8>
  503fa8:	00000000 	.word	0x00000000
  503fac:	43480000 	.word	0x43480000
  503fb0:	42c80000 	.word	0x42c80000
  503fb4:	00984de4 	.word	0x00984de4
