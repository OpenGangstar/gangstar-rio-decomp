/* _ZN7Jetpack10updateLeanEf
 * Jetpack::updateLean(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27968
 * Address: 0x004f0a00  Size: 0x23c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 27968
 * Status: analysis listing
 */

004f0a00 <_ZN7Jetpack10updateLeanEf>:
  4f0a00:	e92d4010 	push	{r4, lr}
  4f0a04:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4f0a08:	e59037d0 	ldr	r3, [r0, #2000]
  4f0a0c:	e24dd028 	sub	sp, sp, #40	; 0x28
  4f0a10:	e1a04000 	mov	r4, r0
  4f0a14:	e3530000 	cmp	r3, #0	; 0x0
  4f0a18:	da000066 	ble	4f0bb8 <_ZN7Jetpack10updateLeanEf+0x1b8>
  4f0a1c:	e59037dc 	ldr	r3, [r0, #2012]
  4f0a20:	e5933000 	ldr	r3, [r3]
  4f0a24:	e3530000 	cmp	r3, #0	; 0x0
  4f0a28:	0a000062 	beq	4f0bb8 <_ZN7Jetpack10updateLeanEf+0x1b8>
  4f0a2c:	e59f31f8 	ldr	r3, [pc, #504]	; 4f0c2c <_ZN7Jetpack10updateLeanEf+0x22c>
  4f0a30:	e79f3003 	ldr	r3, [pc, r3]
  4f0a34:	e5d33000 	ldrb	r3, [r3]
  4f0a38:	e3530000 	cmp	r3, #0	; 0x0
  4f0a3c:	0a00005d 	beq	4f0bb8 <_ZN7Jetpack10updateLeanEf+0x1b8>
  4f0a40:	e5902184 	ldr	r2, [r0, #388]
  4f0a44:	eddf7a75 	flds	s15, [pc, #468]
  4f0a48:	ed927a16 	flds	s14, [r2, #88]
  4f0a4c:	ee279a27 	fmuls	s18, s14, s15
  4f0a50:	e28d0010 	add	r0, sp, #16	; 0x10
  4f0a54:	e1a01004 	mov	r1, r4
  4f0a58:	e5943000 	ldr	r3, [r4]
  4f0a5c:	ed927a15 	flds	s14, [r2, #84]
  4f0a60:	e59422e0 	ldr	r2, [r4, #736]
  4f0a64:	ed92aa0c 	flds	s20, [r2, #48]
  4f0a68:	ee679a27 	fmuls	s19, s14, s15
  4f0a6c:	e1a0e00f 	mov	lr, pc
  4f0a70:	e593f074 	ldr	pc, [r3, #116]
  4f0a74:	eddd7a05 	flds	s15, [sp, #20]
  4f0a78:	e5943000 	ldr	r3, [r4]
  4f0a7c:	e28d0004 	add	r0, sp, #4	; 0x4
  4f0a80:	e1a01004 	mov	r1, r4
  4f0a84:	ee698a27 	fmuls	s17, s18, s15
  4f0a88:	eddd7a04 	flds	s15, [sp, #16]
  4f0a8c:	ee498aa7 	fmacs	s17, s19, s15
  4f0a90:	eddd7a06 	flds	s15, [sp, #24]
  4f0a94:	ee4a8a27 	fmacs	s17, s20, s15
  4f0a98:	e1a0e00f 	mov	lr, pc
  4f0a9c:	e593f078 	ldr	pc, [r3, #120]
  4f0aa0:	eddd7a02 	flds	s15, [sp, #8]
  4f0aa4:	e5943024 	ldr	r3, [r4, #36]
  4f0aa8:	e3530000 	cmp	r3, #0	; 0x0
  4f0aac:	ee298a27 	fmuls	s16, s18, s15
  4f0ab0:	eddd7a01 	flds	s15, [sp, #4]
  4f0ab4:	ee098aa7 	fmacs	s16, s19, s15
  4f0ab8:	eddd7a03 	flds	s15, [sp, #12]
  4f0abc:	ee0a8a27 	fmacs	s16, s20, s15
  4f0ac0:	0a00004a 	beq	4f0bf0 <_ZN7Jetpack10updateLeanEf+0x1f0>
  4f0ac4:	e1a00003 	mov	r0, r3
  4f0ac8:	e5933000 	ldr	r3, [r3]
  4f0acc:	e1a0e00f 	mov	lr, pc
  4f0ad0:	e593f050 	ldr	pc, [r3, #80]
  4f0ad4:	edd07a09 	flds	s15, [r0, #36]
  4f0ad8:	ee697a27 	fmuls	s15, s18, s15
  4f0adc:	edd06a08 	flds	s13, [r0, #32]
  4f0ae0:	ed907a0a 	flds	s14, [r0, #40]
  4f0ae4:	ed8d8a08 	fsts	s16, [sp, #32]
  4f0ae8:	edcd8a07 	fsts	s17, [sp, #28]
  4f0aec:	ee497aa6 	fmacs	s15, s19, s13
  4f0af0:	ee288a08 	fmuls	s16, s16, s16
  4f0af4:	ee4a7a07 	fmacs	s15, s20, s14
  4f0af8:	ee088aa8 	fmacs	s16, s17, s17
  4f0afc:	edcd7a09 	fsts	s15, [sp, #36]
  4f0b00:	ee078aa7 	fmacs	s16, s15, s15
  4f0b04:	eeb18ac8 	fsqrts	s16, s16
  4f0b08:	eeb58a40 	fcmpzs	s16
  4f0b0c:	eef1fa10 	fmstat
  4f0b10:	1a00002b 	bne	4f0bc4 <_ZN7Jetpack10updateLeanEf+0x1c4>
  4f0b14:	eddf7a42 	flds	s15, [pc, #264]
  4f0b18:	eec87a27 	fdivs	s15, s16, s15
  4f0b1c:	eef57a40 	fcmpzs	s15
  4f0b20:	ed9f7a40 	flds	s14, [pc, #256]
  4f0b24:	eef1fa10 	fmstat
  4f0b28:	4ef07a47 	fcpysmi	s15, s14
  4f0b2c:	eddd6a07 	flds	s13, [sp, #28]
  4f0b30:	ed9d6a08 	flds	s12, [sp, #32]
  4f0b34:	ee676aa6 	fmuls	s13, s15, s13
  4f0b38:	ed9f7a3a 	flds	s14, [pc, #232]
  4f0b3c:	eddd5a09 	flds	s11, [sp, #36]
  4f0b40:	ee276a86 	fmuls	s12, s15, s12
  4f0b44:	edcd6a07 	fsts	s13, [sp, #28]
  4f0b48:	ed8d6a08 	fsts	s12, [sp, #32]
  4f0b4c:	ee376a46 	fsubs	s12, s14, s12
  4f0b50:	ee367a87 	fadds	s14, s13, s14
  4f0b54:	ee657aa7 	fmuls	s15, s11, s15
  4f0b58:	eeb75ac6 	fcvtds	d5, s12
  4f0b5c:	edcd7a09 	fsts	s15, [sp, #36]
  4f0b60:	eeb76ac7 	fcvtds	d6, s14
  4f0b64:	ec532b15 	vmov	r2, r3, d5
  4f0b68:	ec510b16 	vmov	r0, r1, d6
  4f0b6c:	ebf9feac 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4f0b70:	ed9f6b28 	vldr	d6, [pc, #160]	; 4f0c18 <_ZN7Jetpack10updateLeanEf+0x218>
  4f0b74:	eddd7a08 	flds	s15, [sp, #32]
  4f0b78:	ee677aa7 	fmuls	s15, s15, s15
  4f0b7c:	ed9d7a07 	flds	s14, [sp, #28]
  4f0b80:	e59437d0 	ldr	r3, [r4, #2000]
  4f0b84:	e59d2024 	ldr	r2, [sp, #36]
  4f0b88:	e3530000 	cmp	r3, #0	; 0x0
  4f0b8c:	c59437dc 	ldrgt	r3, [r4, #2012]
  4f0b90:	ee477a07 	fmacs	s15, s14, s14
  4f0b94:	ec410b15 	vmov	d5, r0, r1
  4f0b98:	c5930000 	ldrgt	r0, [r3]
  4f0b9c:	d3a00000 	movle	r0, #0	; 0x0
  4f0ba0:	ee856b06 	fdivd	d6, d5, d6
  4f0ba4:	eef17ae7 	fsqrts	s15, s15
  4f0ba8:	eeb77bc6 	fcvtsd	s14, d6
  4f0bac:	ee173a90 	fmrs	r3, s15
  4f0bb0:	ee171a10 	fmrs	r1, s14
  4f0bb4:	eb021e80 	bl	5785bc <_ZN9Character11jetpackLeanEfff>
  4f0bb8:	e28dd028 	add	sp, sp, #40	; 0x28
  4f0bbc:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4f0bc0:	e8bd8010 	pop	{r4, pc}
  4f0bc4:	e28d001c 	add	r0, sp, #28	; 0x1c
  4f0bc8:	ee181a10 	fmrs	r1, s16
  4f0bcc:	eb00904b 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4f0bd0:	eddf7a13 	flds	s15, [pc, #76]
  4f0bd4:	eec87a27 	fdivs	s15, s16, s15
  4f0bd8:	eeb77a00 	fconsts	s14, #112
  4f0bdc:	eef47ac7 	fcmpes	s15, s14
  4f0be0:	eef1fa10 	fmstat
  4f0be4:	cef07a47 	fcpysgt	s15, s14
  4f0be8:	caffffcf 	bgt	4f0b2c <_ZN7Jetpack10updateLeanEf+0x12c>
  4f0bec:	eaffffca 	b	4f0b1c <_ZN7Jetpack10updateLeanEf+0x11c>
  4f0bf0:	e59f0038 	ldr	r0, [pc, #56]	; 4f0c30 <_ZN7Jetpack10updateLeanEf+0x230>
  4f0bf4:	e3a010a6 	mov	r1, #166	; 0xa6
  4f0bf8:	e59f2034 	ldr	r2, [pc, #52]	; 4f0c34 <_ZN7Jetpack10updateLeanEf+0x234>
  4f0bfc:	e59f3034 	ldr	r3, [pc, #52]	; 4f0c38 <_ZN7Jetpack10updateLeanEf+0x238>
  4f0c00:	e08f0000 	add	r0, pc, r0
  4f0c04:	e08f2002 	add	r2, pc, r2
  4f0c08:	e08f3003 	add	r3, pc, r3
  4f0c0c:	ebfa01db 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f0c10:	e5943024 	ldr	r3, [r4, #36]
  4f0c14:	eaffffaa 	b	4f0ac4 <_ZN7Jetpack10updateLeanEf+0xc4>
  4f0c18:	20000000 	.word	0x20000000
  4f0c1c:	400921ff 	.word	0x400921ff
  4f0c20:	42c80000 	.word	0x42c80000
  4f0c24:	447a0000 	.word	0x447a0000
  4f0c28:	00000000 	.word	0x00000000
  4f0c2c:	00998e34 	.word	0x00998e34
  4f0c30:	00839194 	.word	0x00839194
  4f0c34:	00853e7c 	.word	0x00853e7c
  4f0c38:	008391c8 	.word	0x008391c8
