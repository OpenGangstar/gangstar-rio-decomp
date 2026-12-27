/* _ZN16InGameMenuLayout9setCameraEv
 * InGameMenuLayout::setCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35271
 * Address: 0x005c29e8  Size: 0x30c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35271
 * Status: analysis listing
 */

005c29e8 <_ZN16InGameMenuLayout9setCameraEv>:
  5c29e8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5c29ec:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5c29f0:	e24dd038 	sub	sp, sp, #56	; 0x38
  5c29f4:	ed9f8ab5 	flds	s16, [pc, #724]
  5c29f8:	e1a05000 	mov	r5, r0
  5c29fc:	ebfcfae8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c2a00:	ebfd056c 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c2a04:	e59f72d0 	ldr	r7, [pc, #720]	; 5c2cdc <_ZN16InGameMenuLayout9setCameraEv+0x2f4>
  5c2a08:	e59f82d0 	ldr	r8, [pc, #720]	; 5c2ce0 <_ZN16InGameMenuLayout9setCameraEv+0x2f8>
  5c2a0c:	e08f7007 	add	r7, pc, r7
  5c2a10:	e7976008 	ldr	r6, [r7, r8]
  5c2a14:	e5969000 	ldr	r9, [r6]
  5c2a18:	e5992000 	ldr	r2, [r9]
  5c2a1c:	e592a154 	ldr	sl, [r2, #340]
  5c2a20:	e5903000 	ldr	r3, [r0]
  5c2a24:	e1a04000 	mov	r4, r0
  5c2a28:	e1a0e00f 	mov	lr, pc
  5c2a2c:	e593f150 	ldr	pc, [r3, #336]
  5c2a30:	e1a01000 	mov	r1, r0
  5c2a34:	e1a00009 	mov	r0, r9
  5c2a38:	e12fff3a 	blx	sl
  5c2a3c:	e5969000 	ldr	r9, [r6]
  5c2a40:	e5943000 	ldr	r3, [r4]
  5c2a44:	e1a00004 	mov	r0, r4
  5c2a48:	e5992000 	ldr	r2, [r9]
  5c2a4c:	e592a134 	ldr	sl, [r2, #308]
  5c2a50:	e1a0e00f 	mov	lr, pc
  5c2a54:	e593f120 	ldr	pc, [r3, #288]
  5c2a58:	e1a01000 	mov	r1, r0
  5c2a5c:	e1a00009 	mov	r0, r9
  5c2a60:	e12fff3a 	blx	sl
  5c2a64:	e5969000 	ldr	r9, [r6]
  5c2a68:	e5943000 	ldr	r3, [r4]
  5c2a6c:	e1a00004 	mov	r0, r4
  5c2a70:	e5992000 	ldr	r2, [r9]
  5c2a74:	e592a12c 	ldr	sl, [r2, #300]
  5c2a78:	e1a0e00f 	mov	lr, pc
  5c2a7c:	e593f118 	ldr	pc, [r3, #280]
  5c2a80:	e1a01000 	mov	r1, r0
  5c2a84:	e1a00009 	mov	r0, r9
  5c2a88:	e12fff3a 	blx	sl
  5c2a8c:	e5969000 	ldr	r9, [r6]
  5c2a90:	e5943000 	ldr	r3, [r4]
  5c2a94:	e1a00004 	mov	r0, r4
  5c2a98:	e5992000 	ldr	r2, [r9]
  5c2a9c:	e592a128 	ldr	sl, [r2, #296]
  5c2aa0:	e1a0e00f 	mov	lr, pc
  5c2aa4:	e593f114 	ldr	pc, [r3, #276]
  5c2aa8:	e1a01000 	mov	r1, r0
  5c2aac:	e1a00009 	mov	r0, r9
  5c2ab0:	e12fff3a 	blx	sl
  5c2ab4:	e5969000 	ldr	r9, [r6]
  5c2ab8:	e5943000 	ldr	r3, [r4]
  5c2abc:	e1a00004 	mov	r0, r4
  5c2ac0:	e5992000 	ldr	r2, [r9]
  5c2ac4:	e592a130 	ldr	sl, [r2, #304]
  5c2ac8:	e1a0e00f 	mov	lr, pc
  5c2acc:	e593f11c 	ldr	pc, [r3, #284]
  5c2ad0:	e1a01000 	mov	r1, r0
  5c2ad4:	e1a00009 	mov	r0, r9
  5c2ad8:	e12fff3a 	blx	sl
  5c2adc:	eef77a00 	fconsts	s15, #112
  5c2ae0:	e5963000 	ldr	r3, [r6]
  5c2ae4:	e28d1028 	add	r1, sp, #40	; 0x28
  5c2ae8:	e1a00003 	mov	r0, r3
  5c2aec:	e5933000 	ldr	r3, [r3]
  5c2af0:	e593310c 	ldr	r3, [r3, #268]
  5c2af4:	ed8d8a0a 	fsts	s16, [sp, #40]
  5c2af8:	ed8d8a0b 	fsts	s16, [sp, #44]
  5c2afc:	edcd7a0c 	fsts	s15, [sp, #48]
  5c2b00:	e12fff33 	blx	r3
  5c2b04:	e5943000 	ldr	r3, [r4]
  5c2b08:	e1a00004 	mov	r0, r4
  5c2b0c:	e596a000 	ldr	sl, [r6]
  5c2b10:	e1a0e00f 	mov	lr, pc
  5c2b14:	e593f050 	ldr	pc, [r3, #80]
  5c2b18:	e1a01000 	mov	r1, r0
  5c2b1c:	e1a0000a 	mov	r0, sl
  5c2b20:	eb0353d7 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c2b24:	e1a00004 	mov	r0, r4
  5c2b28:	e5943000 	ldr	r3, [r4]
  5c2b2c:	e1a0e00f 	mov	lr, pc
  5c2b30:	e593f11c 	ldr	pc, [r3, #284]
  5c2b34:	eef77a08 	fconsts	s15, #120
  5c2b38:	ee070a10 	fmsr	s14, r0
  5c2b3c:	ee777a67 	fsubs	s15, s14, s15
  5c2b40:	eef47ac8 	fcmpes	s15, s16
  5c2b44:	eef1fa10 	fmstat
  5c2b48:	da000047 	ble	5c2c6c <_ZN16InGameMenuLayout9setCameraEv+0x284>
  5c2b4c:	eef28a04 	fconsts	s17, #36
  5c2b50:	ed9f9a5f 	flds	s18, [pc, #380]
  5c2b54:	e5966000 	ldr	r6, [r6]
  5c2b58:	e5963000 	ldr	r3, [r6]
  5c2b5c:	e59340a8 	ldr	r4, [r3, #168]
  5c2b60:	eeb07a68 	fcpys	s14, s17
  5c2b64:	ee077a89 	fmacs	s14, s15, s18
  5c2b68:	eeb09a47 	fcpys	s18, s14
  5c2b6c:	ed9f7a59 	flds	s14, [pc, #356]
  5c2b70:	ee478a87 	fmacs	s17, s15, s14
  5c2b74:	ebfcfa8a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c2b78:	e28d101c 	add	r1, sp, #28	; 0x1c
  5c2b7c:	edd07a16 	flds	s15, [r0, #88]
  5c2b80:	edd06a14 	flds	s13, [r0, #80]
  5c2b84:	ed907a15 	flds	s14, [r0, #84]
  5c2b88:	ee788aa6 	fadds	s17, s17, s13
  5c2b8c:	e1a00006 	mov	r0, r6
  5c2b90:	ee399a07 	fadds	s18, s18, s14
  5c2b94:	edcd8a07 	fsts	s17, [sp, #28]
  5c2b98:	ee378a88 	fadds	s16, s15, s16
  5c2b9c:	ed8d9a08 	fsts	s18, [sp, #32]
  5c2ba0:	ed8d8a09 	fsts	s16, [sp, #36]
  5c2ba4:	e12fff34 	blx	r4
  5c2ba8:	e7974008 	ldr	r4, [r7, r8]
  5c2bac:	e5948000 	ldr	r8, [r4]
  5c2bb0:	e5983000 	ldr	r3, [r8]
  5c2bb4:	e5936100 	ldr	r6, [r3, #256]
  5c2bb8:	ebfcfa79 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c2bbc:	e28d1004 	add	r1, sp, #4	; 0x4
  5c2bc0:	e1a03000 	mov	r3, r0
  5c2bc4:	e1a00008 	mov	r0, r8
  5c2bc8:	edd37a21 	flds	s15, [r3, #132]
  5c2bcc:	edcd7a01 	fsts	s15, [sp, #4]
  5c2bd0:	edd37a22 	flds	s15, [r3, #136]
  5c2bd4:	edcd7a02 	fsts	s15, [sp, #8]
  5c2bd8:	edd37a23 	flds	s15, [r3, #140]
  5c2bdc:	edcd7a03 	fsts	s15, [sp, #12]
  5c2be0:	e12fff36 	blx	r6
  5c2be4:	e5940000 	ldr	r0, [r4]
  5c2be8:	eb02fa58 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c2bec:	e59f30f0 	ldr	r3, [pc, #240]	; 5c2ce4 <_ZN16InGameMenuLayout9setCameraEv+0x2fc>
  5c2bf0:	e7973003 	ldr	r3, [r7, r3]
  5c2bf4:	e5934000 	ldr	r4, [r3]
  5c2bf8:	e5946004 	ldr	r6, [r4, #4]
  5c2bfc:	e3560000 	cmp	r6, #0	; 0x0
  5c2c00:	0a000028 	beq	5c2ca8 <_ZN16InGameMenuLayout9setCameraEv+0x2c0>
  5c2c04:	e595300c 	ldr	r3, [r5, #12]
  5c2c08:	e5962000 	ldr	r2, [r6]
  5c2c0c:	e5933024 	ldr	r3, [r3, #36]
  5c2c10:	e5924070 	ldr	r4, [r2, #112]
  5c2c14:	e3530000 	cmp	r3, #0	; 0x0
  5c2c18:	e58d3034 	str	r3, [sp, #52]
  5c2c1c:	0a000005 	beq	5c2c38 <_ZN16InGameMenuLayout9setCameraEv+0x250>
  5c2c20:	e5932000 	ldr	r2, [r3]
  5c2c24:	e3a01001 	mov	r1, #1	; 0x1
  5c2c28:	e512000c 	ldr	r0, [r2, #-12]
  5c2c2c:	e2800004 	add	r0, r0, #4	; 0x4
  5c2c30:	e0830000 	add	r0, r3, r0
  5c2c34:	ebf71001 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c2c38:	e1a00006 	mov	r0, r6
  5c2c3c:	e28d1034 	add	r1, sp, #52	; 0x34
  5c2c40:	e12fff34 	blx	r4
  5c2c44:	e59d3034 	ldr	r3, [sp, #52]
  5c2c48:	e3530000 	cmp	r3, #0	; 0x0
  5c2c4c:	0a000003 	beq	5c2c60 <_ZN16InGameMenuLayout9setCameraEv+0x278>
  5c2c50:	e5932000 	ldr	r2, [r3]
  5c2c54:	e512000c 	ldr	r0, [r2, #-12]
  5c2c58:	e0830000 	add	r0, r3, r0
  5c2c5c:	ebf71a5e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c2c60:	e28dd038 	add	sp, sp, #56	; 0x38
  5c2c64:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5c2c68:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5c2c6c:	e5966000 	ldr	r6, [r6]
  5c2c70:	e5963000 	ldr	r3, [r6]
  5c2c74:	e59340a8 	ldr	r4, [r3, #168]
  5c2c78:	ebfcfa49 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c2c7c:	e28d1010 	add	r1, sp, #16	; 0x10
  5c2c80:	e1a03000 	mov	r3, r0
  5c2c84:	e1a00006 	mov	r0, r6
  5c2c88:	edd37a14 	flds	s15, [r3, #80]
  5c2c8c:	edcd7a04 	fsts	s15, [sp, #16]
  5c2c90:	edd37a15 	flds	s15, [r3, #84]
  5c2c94:	edcd7a05 	fsts	s15, [sp, #20]
  5c2c98:	edd37a16 	flds	s15, [r3, #88]
  5c2c9c:	edcd7a06 	fsts	s15, [sp, #24]
  5c2ca0:	e12fff34 	blx	r4
  5c2ca4:	eaffffbf 	b	5c2ba8 <_ZN16InGameMenuLayout9setCameraEv+0x1c0>
  5c2ca8:	e59f0038 	ldr	r0, [pc, #56]	; 5c2ce8 <_ZN16InGameMenuLayout9setCameraEv+0x300>
  5c2cac:	e3a010a6 	mov	r1, #166	; 0xa6
  5c2cb0:	e59f2034 	ldr	r2, [pc, #52]	; 5c2cec <_ZN16InGameMenuLayout9setCameraEv+0x304>
  5c2cb4:	e59f3034 	ldr	r3, [pc, #52]	; 5c2cf0 <_ZN16InGameMenuLayout9setCameraEv+0x308>
  5c2cb8:	e08f0000 	add	r0, pc, r0
  5c2cbc:	e08f2002 	add	r2, pc, r2
  5c2cc0:	e08f3003 	add	r3, pc, r3
  5c2cc4:	ebf6b9ad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c2cc8:	e5946004 	ldr	r6, [r4, #4]
  5c2ccc:	eaffffcc 	b	5c2c04 <_ZN16InGameMenuLayout9setCameraEv+0x21c>
  5c2cd0:	00000000 	.word	0x00000000
  5c2cd4:	42f00000 	.word	0x42f00000
  5c2cd8:	428c0000 	.word	0x428c0000
  5c2cdc:	008c2a98 	.word	0x008c2a98
  5c2ce0:	00001f5c 	.word	0x00001f5c
  5c2ce4:	00000618 	.word	0x00000618
  5c2ce8:	007670dc 	.word	0x007670dc
  5c2cec:	0078f2dc 	.word	0x0078f2dc
  5c2cf0:	00767110 	.word	0x00767110
