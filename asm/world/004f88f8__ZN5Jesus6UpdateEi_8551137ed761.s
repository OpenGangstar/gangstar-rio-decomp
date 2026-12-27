/* _ZN5Jesus6UpdateEi
 * Jesus::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23292
 * Address: 0x004f88f8  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23292
 * Status: analysis listing
 */

004f88f8 <_ZN5Jesus6UpdateEi>:
  4f88f8:	e92d4010 	push	{r4, lr}
  4f88fc:	ed2d8b02 	vstmdb	sp!, {d8}
  4f8900:	e1a04000 	mov	r4, r0
  4f8904:	e24dd030 	sub	sp, sp, #48	; 0x30
  4f8908:	ebfb4d40 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  4f890c:	e5943000 	ldr	r3, [r4]
  4f8910:	e28d0024 	add	r0, sp, #36	; 0x24
  4f8914:	e1a01004 	mov	r1, r4
  4f8918:	e1a0e00f 	mov	lr, pc
  4f891c:	e593f06c 	ldr	pc, [r3, #108]
  4f8920:	e59400b0 	ldr	r0, [r4, #176]
  4f8924:	eddf7a42 	flds	s15, [pc, #264]
  4f8928:	ed9d7a0b 	flds	s14, [sp, #44]
  4f892c:	edcd7a07 	fsts	s15, [sp, #28]
  4f8930:	edcd7a06 	fsts	s15, [sp, #24]
  4f8934:	eddf7a3f 	flds	s15, [pc, #252]
  4f8938:	ee676a27 	fmuls	s13, s14, s15
  4f893c:	e28d2018 	add	r2, sp, #24	; 0x18
  4f8940:	eef77a00 	fconsts	s15, #112
  4f8944:	ee161a90 	fmrs	r1, s13
  4f8948:	edcd7a08 	fsts	s15, [sp, #32]
  4f894c:	eb11c565 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f8950:	e59f30e8 	ldr	r3, [pc, #232]	; 4f8a40 <_ZN5Jesus6UpdateEi+0x148>
  4f8954:	e79f3003 	ldr	r3, [pc, r3]
  4f8958:	e5d33000 	ldrb	r3, [r3]
  4f895c:	e3530000 	cmp	r3, #0	; 0x0
  4f8960:	0a000002 	beq	4f8970 <_ZN5Jesus6UpdateEi+0x78>
  4f8964:	e28dd030 	add	sp, sp, #48	; 0x30
  4f8968:	ecbd8b02 	vldmia	sp!, {d8}
  4f896c:	e8bd8010 	pop	{r4, pc}
  4f8970:	e1a01004 	mov	r1, r4
  4f8974:	e5943000 	ldr	r3, [r4]
  4f8978:	e28d000c 	add	r0, sp, #12	; 0xc
  4f897c:	e1a0e00f 	mov	lr, pc
  4f8980:	e593f06c 	ldr	pc, [r3, #108]
  4f8984:	eb002306 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4f8988:	e590301c 	ldr	r3, [r0, #28]
  4f898c:	e1a00003 	mov	r0, r3
  4f8990:	e5933000 	ldr	r3, [r3]
  4f8994:	e1a0e00f 	mov	lr, pc
  4f8998:	e593f008 	ldr	pc, [r3, #8]
  4f899c:	ed9d6a04 	flds	s12, [sp, #16]
  4f89a0:	e5943000 	ldr	r3, [r4]
  4f89a4:	e1a01004 	mov	r1, r4
  4f89a8:	edd06a01 	flds	s13, [r0, #4]
  4f89ac:	ee766a66 	fsubs	s13, s12, s13
  4f89b0:	ed907a00 	flds	s14, [r0]
  4f89b4:	edd07a02 	flds	s15, [r0, #8]
  4f89b8:	e1a0000d 	mov	r0, sp
  4f89bc:	ee268aa6 	fmuls	s16, s13, s13
  4f89c0:	eddd6a03 	flds	s13, [sp, #12]
  4f89c4:	ee367ac7 	fsubs	s14, s13, s14
  4f89c8:	ee078a07 	fmacs	s16, s14, s14
  4f89cc:	ed9d7a05 	flds	s14, [sp, #20]
  4f89d0:	ee777a67 	fsubs	s15, s14, s15
  4f89d4:	ee078aa7 	fmacs	s16, s15, s15
  4f89d8:	e1a0e00f 	mov	lr, pc
  4f89dc:	e593f06c 	ldr	pc, [r3, #108]
  4f89e0:	e5943008 	ldr	r3, [r4, #8]
  4f89e4:	e3130002 	tst	r3, #2	; 0x2
  4f89e8:	0a000008 	beq	4f8a10 <_ZN5Jesus6UpdateEi+0x118>
  4f89ec:	eddf7a12 	flds	s15, [pc, #72]
  4f89f0:	eeb48ae7 	fcmpes	s16, s15
  4f89f4:	eef1fa10 	fmstat
  4f89f8:	daffffd9 	ble	4f8964 <_ZN5Jesus6UpdateEi+0x6c>
  4f89fc:	e1a00004 	mov	r0, r4
  4f8a00:	e5943000 	ldr	r3, [r4]
  4f8a04:	e1a0e00f 	mov	lr, pc
  4f8a08:	e593f138 	ldr	pc, [r3, #312]
  4f8a0c:	eaffffd4 	b	4f8964 <_ZN5Jesus6UpdateEi+0x6c>
  4f8a10:	eddf7a09 	flds	s15, [pc, #36]
  4f8a14:	eeb48ae7 	fcmpes	s16, s15
  4f8a18:	eef1fa10 	fmstat
  4f8a1c:	8affffd0 	bhi	4f8964 <_ZN5Jesus6UpdateEi+0x6c>
  4f8a20:	e1a00004 	mov	r0, r4
  4f8a24:	e5943000 	ldr	r3, [r4]
  4f8a28:	e1a0e00f 	mov	lr, pc
  4f8a2c:	e593f134 	ldr	pc, [r3, #308]
  4f8a30:	eaffffcb 	b	4f8964 <_ZN5Jesus6UpdateEi+0x6c>
  4f8a34:	00000000 	.word	0x00000000
  4f8a38:	3c23d70a 	.word	0x3c23d70a
  4f8a3c:	50ba43b7 	.word	0x50ba43b7
  4f8a40:	009911ec 	.word	0x009911ec
