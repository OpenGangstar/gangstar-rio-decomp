/* _ZN7Jetpack17calculateRotationEff
 * Jetpack::calculateRotation(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10003
 * Address: 0x004f0830  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 10003
 * Status: analysis listing
 */

004f0830 <_ZN7Jetpack17calculateRotationEff>:
  4f0830:	eeff7a00 	fconsts	s15, #240
  4f0834:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f0838:	ed2d8b02 	vstmdb	sp!, {d8}
  4f083c:	e24dd044 	sub	sp, sp, #68	; 0x44
  4f0840:	ed9f8a6c 	flds	s16, [pc, #432]
  4f0844:	e1a04000 	mov	r4, r0
  4f0848:	ed8d8a0d 	fsts	s16, [sp, #52]
  4f084c:	ed8d8a0f 	fsts	s16, [sp, #60]
  4f0850:	e28d001c 	add	r0, sp, #28	; 0x1c
  4f0854:	e1a05002 	mov	r5, r2
  4f0858:	edcd7a0e 	fsts	s15, [sp, #56]
  4f085c:	e5913000 	ldr	r3, [r1]
  4f0860:	e1a0e00f 	mov	lr, pc
  4f0864:	e593f06c 	ldr	pc, [r3, #108]
  4f0868:	eb00434d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4f086c:	eb004619 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4f0870:	eddd7a08 	flds	s15, [sp, #32]
  4f0874:	ed9d7a07 	flds	s14, [sp, #28]
  4f0878:	edcd7a0b 	fsts	s15, [sp, #44]
  4f087c:	ed8d7a0a 	fsts	s14, [sp, #40]
  4f0880:	eddd6a09 	flds	s13, [sp, #36]
  4f0884:	edcd6a0c 	fsts	s13, [sp, #48]
  4f0888:	edd06a00 	flds	s13, [r0]
  4f088c:	ee377a66 	fsubs	s14, s14, s13
  4f0890:	ed8d7a0a 	fsts	s14, [sp, #40]
  4f0894:	edd06a01 	flds	s13, [r0, #4]
  4f0898:	ee776ae6 	fsubs	s13, s15, s13
  4f089c:	ed8d8a0c 	fsts	s16, [sp, #48]
  4f08a0:	ee667aa6 	fmuls	s15, s13, s13
  4f08a4:	edcd6a0b 	fsts	s13, [sp, #44]
  4f08a8:	ee477a07 	fmacs	s15, s14, s14
  4f08ac:	ee378a88 	fadds	s16, s15, s16
  4f08b0:	eeb58a40 	fcmpzs	s16
  4f08b4:	eef1fa10 	fmstat
  4f08b8:	1a000023 	bne	4f094c <_ZN7Jetpack17calculateRotationEff+0x11c>
  4f08bc:	e1a03005 	mov	r3, r5
  4f08c0:	e3a05000 	mov	r5, #0	; 0x0
  4f08c4:	e28d6010 	add	r6, sp, #16	; 0x10
  4f08c8:	e1a01005 	mov	r1, r5
  4f08cc:	e1a02005 	mov	r2, r5
  4f08d0:	e1a0000d 	mov	r0, sp
  4f08d4:	ebfec8fd 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4f08d8:	e1a0100d 	mov	r1, sp
  4f08dc:	e1a00006 	mov	r0, r6
  4f08e0:	e28d2028 	add	r2, sp, #40	; 0x28
  4f08e4:	ebfa6277 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4f08e8:	eef77a00 	fconsts	s15, #112
  4f08ec:	e5845008 	str	r5, [r4, #8]
  4f08f0:	e1a02006 	mov	r2, r6
  4f08f4:	e5845000 	str	r5, [r4]
  4f08f8:	e1a00004 	mov	r0, r4
  4f08fc:	e5845004 	str	r5, [r4, #4]
  4f0900:	e28d1034 	add	r1, sp, #52	; 0x34
  4f0904:	e1a0700d 	mov	r7, sp
  4f0908:	edc47a03 	fsts	s15, [r4, #12]
  4f090c:	ebfa628e 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4f0910:	edd46a01 	flds	s13, [r4, #4]
  4f0914:	ee667aa6 	fmuls	s15, s13, s13
  4f0918:	ed946a00 	flds	s12, [r4]
  4f091c:	ed947a02 	flds	s14, [r4, #8]
  4f0920:	edd45a03 	flds	s11, [r4, #12]
  4f0924:	ee467a06 	fmacs	s15, s12, s12
  4f0928:	ee477a07 	fmacs	s15, s14, s14
  4f092c:	ee457aa5 	fmacs	s15, s11, s11
  4f0930:	eef57a40 	fcmpzs	s15
  4f0934:	eef1fa10 	fmstat
  4f0938:	1a000013 	bne	4f098c <_ZN7Jetpack17calculateRotationEff+0x15c>
  4f093c:	e1a00004 	mov	r0, r4
  4f0940:	e28dd044 	add	sp, sp, #68	; 0x44
  4f0944:	ecbd8b02 	vldmia	sp!, {d8}
  4f0948:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f094c:	eef17ac8 	fsqrts	s15, s16
  4f0950:	eef47a67 	fcmps	s15, s15
  4f0954:	eef1fa10 	fmstat
  4f0958:	1a000022 	bne	4f09e8 <_ZN7Jetpack17calculateRotationEff+0x1b8>
  4f095c:	eeb77a00 	fconsts	s14, #112
  4f0960:	eec77a27 	fdivs	s15, s14, s15
  4f0964:	ed9d7a0c 	flds	s14, [sp, #48]
  4f0968:	ee676a27 	fmuls	s13, s14, s15
  4f096c:	ed9d7a0a 	flds	s14, [sp, #40]
  4f0970:	edcd6a0c 	fsts	s13, [sp, #48]
  4f0974:	ee277a27 	fmuls	s14, s14, s15
  4f0978:	eddd6a0b 	flds	s13, [sp, #44]
  4f097c:	ee667aa7 	fmuls	s15, s13, s15
  4f0980:	ed8d7a0a 	fsts	s14, [sp, #40]
  4f0984:	edcd7a0b 	fsts	s15, [sp, #44]
  4f0988:	eaffffcb 	b	4f08bc <_ZN7Jetpack17calculateRotationEff+0x8c>
  4f098c:	eeb15ae7 	fsqrts	s10, s15
  4f0990:	eeb45a45 	fcmps	s10, s10
  4f0994:	eef1fa10 	fmstat
  4f0998:	1a00000a 	bne	4f09c8 <_ZN7Jetpack17calculateRotationEff+0x198>
  4f099c:	eef77a00 	fconsts	s15, #112
  4f09a0:	eec77a85 	fdivs	s15, s15, s10
  4f09a4:	ee655aa7 	fmuls	s11, s11, s15
  4f09a8:	ee266a27 	fmuls	s12, s12, s15
  4f09ac:	edc45a03 	fsts	s11, [r4, #12]
  4f09b0:	ee666aa7 	fmuls	s13, s13, s15
  4f09b4:	ed846a00 	fsts	s12, [r4]
  4f09b8:	ee677a27 	fmuls	s15, s14, s15
  4f09bc:	edc46a01 	fsts	s13, [r4, #4]
  4f09c0:	edc47a02 	fsts	s15, [r4, #8]
  4f09c4:	eaffffdc 	b	4f093c <_ZN7Jetpack17calculateRotationEff+0x10c>
  4f09c8:	ee170a90 	fmrs	r0, s15
  4f09cc:	ebf9ff95 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f09d0:	ed946a00 	flds	s12, [r4]
  4f09d4:	edd46a01 	flds	s13, [r4, #4]
  4f09d8:	ed947a02 	flds	s14, [r4, #8]
  4f09dc:	edd45a03 	flds	s11, [r4, #12]
  4f09e0:	ee050a10 	fmsr	s10, r0
  4f09e4:	eaffffec 	b	4f099c <_ZN7Jetpack17calculateRotationEff+0x16c>
  4f09e8:	ee180a10 	fmrs	r0, s16
  4f09ec:	ebf9ff8d 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4f09f0:	ee070a90 	fmsr	s15, r0
  4f09f4:	eaffffd8 	b	4f095c <_ZN7Jetpack17calculateRotationEff+0x12c>
  4f09f8:	00000000 	.word	0x00000000
