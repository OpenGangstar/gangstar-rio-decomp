/* _ZN9FPSCamera12updateScrollEv
 * FPSCamera::updateScroll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33516
 * Address: 0x00507ab0  Size: 0x278
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33516
 * Status: analysis listing
 */

00507ab0 <_ZN9FPSCamera12updateScrollEv>:
  507ab0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  507ab4:	ed2d8b02 	vstmdb	sp!, {d8}
  507ab8:	e590205c 	ldr	r2, [r0, #92]
  507abc:	eddf6a8f 	flds	s13, [pc, #572]
  507ac0:	e5903060 	ldr	r3, [r0, #96]
  507ac4:	e24dd024 	sub	sp, sp, #36	; 0x24
  507ac8:	e59f5240 	ldr	r5, [pc, #576]	; 507d10 <_ZN9FPSCamera12updateScrollEv+0x260>
  507acc:	e1a04000 	mov	r4, r0
  507ad0:	e0020292 	mul	r2, r2, r2
  507ad4:	e08f5005 	add	r5, pc, r5
  507ad8:	e0222393 	mla	r2, r3, r3, r2
  507adc:	ee072a90 	fmsr	s15, r2
  507ae0:	eef87ae7 	fsitos	s15, s15
  507ae4:	eef47ae6 	fcmpes	s15, s13
  507ae8:	eef1fa10 	fmstat
  507aec:	8a000011 	bhi	507b38 <_ZN9FPSCamera12updateScrollEv+0x88>
  507af0:	edd07a1a 	flds	s15, [r0, #104]
  507af4:	ee677aa7 	fmuls	s15, s15, s15
  507af8:	ed907a19 	flds	s14, [r0, #100]
  507afc:	ee477a07 	fmacs	s15, s14, s14
  507b00:	ed9f7a7f 	flds	s14, [pc, #508]
  507b04:	eef47ac7 	fcmpes	s15, s14
  507b08:	eef1fa10 	fmstat
  507b0c:	8a000009 	bhi	507b38 <_ZN9FPSCamera12updateScrollEv+0x88>
  507b10:	edd07a1c 	flds	s15, [r0, #112]
  507b14:	ee677aa7 	fmuls	s15, s15, s15
  507b18:	ed907a1b 	flds	s14, [r0, #108]
  507b1c:	ee477a07 	fmacs	s15, s14, s14
  507b20:	ed9f7a78 	flds	s14, [pc, #480]
  507b24:	eef47ac7 	fcmpes	s15, s14
  507b28:	eef1fa10 	fmstat
  507b2c:	9dc06a1a 	fstsls	s13, [r0, #104]
  507b30:	9dc06a19 	fstsls	s13, [r0, #100]
  507b34:	9a000052 	bls	507c84 <_ZN9FPSCamera12updateScrollEv+0x1d4>
  507b38:	ebfa26b4 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  507b3c:	ee070a90 	fmsr	s15, r0
  507b40:	eeb88ae7 	fsitos	s16, s15
  507b44:	ebfa26b9 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  507b48:	ee070a10 	fmsr	s14, r0
  507b4c:	eef88ac7 	fsitos	s17, s14
  507b50:	ebffe693 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  507b54:	ebffe8eb 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  507b58:	e59f31b4 	ldr	r3, [pc, #436]	; 507d14 <_ZN9FPSCamera12updateScrollEv+0x264>
  507b5c:	edd47a1a 	flds	s15, [r4, #104]
  507b60:	e7953003 	ldr	r3, [r5, r3]
  507b64:	ed937a00 	flds	s14, [r3]
  507b68:	eef47ac7 	fcmpes	s15, s14
  507b6c:	eef1fa10 	fmstat
  507b70:	ee060a90 	fmsr	s13, r0
  507b74:	4a000045 	bmi	507c90 <_ZN9FPSCamera12updateScrollEv+0x1e0>
  507b78:	eef75a00 	fconsts	s11, #112
  507b7c:	e59f0194 	ldr	r0, [pc, #404]	; 507d18 <_ZN9FPSCamera12updateScrollEv+0x268>
  507b80:	ed947a19 	flds	s14, [r4, #100]
  507b84:	e594105c 	ldr	r1, [r4, #92]
  507b88:	e5942054 	ldr	r2, [r4, #84]
  507b8c:	e3a03000 	mov	r3, #0	; 0x0
  507b90:	e7950000 	ldr	r0, [r5, r0]
  507b94:	ed906a00 	flds	s12, [r0]
  507b98:	e0612002 	rsb	r2, r1, r2
  507b9c:	ee052a10 	fmsr	s10, r2
  507ba0:	e594c058 	ldr	ip, [r4, #88]
  507ba4:	e5942060 	ldr	r2, [r4, #96]
  507ba8:	e062c00c 	rsb	ip, r2, ip
  507bac:	ee04ca10 	fmsr	s8, ip
  507bb0:	e59fc164 	ldr	ip, [pc, #356]	; 507d1c <_ZN9FPSCamera12updateScrollEv+0x26c>
  507bb4:	ee267a07 	fmuls	s14, s12, s14
  507bb8:	e795c00c 	ldr	ip, [r5, ip]
  507bbc:	ee356ac6 	fsubs	s12, s11, s12
  507bc0:	eeb85ac5 	fsitos	s10, s10
  507bc4:	ee057a06 	fmacs	s14, s10, s12
  507bc8:	eec64a88 	fdivs	s9, s13, s16
  507bcc:	ed847a19 	fsts	s14, [r4, #100]
  507bd0:	ed906a00 	flds	s12, [r0]
  507bd4:	ee865aa8 	fdivs	s10, s13, s17
  507bd8:	ee667a27 	fmuls	s15, s12, s15
  507bdc:	ee356ac6 	fsubs	s12, s11, s12
  507be0:	eef86ac4 	fsitos	s13, s8
  507be4:	ee467a86 	fmacs	s15, s13, s12
  507be8:	edc47a1a 	fsts	s15, [r4, #104]
  507bec:	eddc6a00 	flds	s13, [ip]
  507bf0:	ee266aa4 	fmuls	s12, s13, s9
  507bf4:	e5841054 	str	r1, [r4, #84]
  507bf8:	e5842058 	str	r2, [r4, #88]
  507bfc:	e5843060 	str	r3, [r4, #96]
  507c00:	e584305c 	str	r3, [r4, #92]
  507c04:	ee656a26 	fmuls	s13, s10, s13
  507c08:	ee278a86 	fmuls	s16, s15, s12
  507c0c:	ee678a26 	fmuls	s17, s14, s13
  507c10:	e59f3108 	ldr	r3, [pc, #264]	; 507d20 <_ZN9FPSCamera12updateScrollEv+0x270>
  507c14:	e28d7010 	add	r7, sp, #16	; 0x10
  507c18:	eeb18a48 	fnegs	s16, s16
  507c1c:	e1a0600d 	mov	r6, sp
  507c20:	e7953003 	ldr	r3, [r5, r3]
  507c24:	e5935000 	ldr	r5, [r3]
  507c28:	e1a00005 	mov	r0, r5
  507c2c:	e5953000 	ldr	r3, [r5]
  507c30:	e593a084 	ldr	sl, [r3, #132]
  507c34:	e1a0e00f 	mov	lr, pc
  507c38:	e593f070 	ldr	pc, [r3, #112]
  507c3c:	eddf7a32 	flds	s15, [pc, #200]
  507c40:	ee287aa7 	fmuls	s14, s17, s15
  507c44:	e3a01000 	mov	r1, #0	; 0x0
  507c48:	e1a02001 	mov	r2, r1
  507c4c:	ee173a10 	fmrs	r3, s14
  507c50:	e1a08000 	mov	r8, r0
  507c54:	e1a00007 	mov	r0, r7
  507c58:	ebfe6c1c 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  507c5c:	e1a02007 	mov	r2, r7
  507c60:	e1a01008 	mov	r1, r8
  507c64:	e1a0000d 	mov	r0, sp
  507c68:	ebfe6d29 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  507c6c:	e1a00005 	mov	r0, r5
  507c70:	e1a0100d 	mov	r1, sp
  507c74:	e12fff3a 	blx	sl
  507c78:	e1a00004 	mov	r0, r4
  507c7c:	ee181a10 	fmrs	r1, s16
  507c80:	ebfffd96 	bl	5072e0 <_ZN9FPSCamera16incVerticalAngleEf>
  507c84:	e28dd024 	add	sp, sp, #36	; 0x24
  507c88:	ecbd8b02 	vldmia	sp!, {d8}
  507c8c:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  507c90:	edd45a1c 	flds	s11, [r4, #112]
  507c94:	ee257aa5 	fmuls	s14, s11, s11
  507c98:	ed946a1b 	flds	s12, [r4, #108]
  507c9c:	ed9f5a19 	flds	s10, [pc, #100]
  507ca0:	ee067a06 	fmacs	s14, s12, s12
  507ca4:	eeb47ac5 	fcmpes	s14, s10
  507ca8:	eef1fa10 	fmstat
  507cac:	daffffb1 	ble	507b78 <_ZN9FPSCamera12updateScrollEv+0xc8>
  507cb0:	eec64a88 	fdivs	s9, s13, s16
  507cb4:	e59f3068 	ldr	r3, [pc, #104]	; 507d24 <_ZN9FPSCamera12updateScrollEv+0x274>
  507cb8:	eddf7a10 	flds	s15, [pc, #64]
  507cbc:	edc47a1a 	fsts	s15, [r4, #104]
  507cc0:	edc47a19 	fsts	s15, [r4, #100]
  507cc4:	e7953003 	ldr	r3, [r5, r3]
  507cc8:	edd37a00 	flds	s15, [r3]
  507ccc:	e59f3048 	ldr	r3, [pc, #72]	; 507d1c <_ZN9FPSCamera12updateScrollEv+0x26c>
  507cd0:	e7953003 	ldr	r3, [r5, r3]
  507cd4:	ee865aa8 	fdivs	s10, s13, s17
  507cd8:	ee277aa5 	fmuls	s14, s15, s11
  507cdc:	ee677a86 	fmuls	s15, s15, s12
  507ce0:	ed847a1c 	fsts	s14, [r4, #112]
  507ce4:	edc47a1b 	fsts	s15, [r4, #108]
  507ce8:	edd36a00 	flds	s13, [r3]
  507cec:	ee266aa4 	fmuls	s12, s13, s9
  507cf0:	ee656a26 	fmuls	s13, s10, s13
  507cf4:	ee268a07 	fmuls	s16, s12, s14
  507cf8:	ee668aa7 	fmuls	s17, s13, s15
  507cfc:	eaffffc3 	b	507c10 <_ZN9FPSCamera12updateScrollEv+0x160>
  507d00:	00000000 	.word	0x00000000
  507d04:	3c23d70a 	.word	0x3c23d70a
  507d08:	3dcccccd 	.word	0x3dcccccd
  507d0c:	3c8efa35 	.word	0x3c8efa35
  507d10:	0097d9d0 	.word	0x0097d9d0
  507d14:	00003fe0 	.word	0x00003fe0
  507d18:	000007e0 	.word	0x000007e0
  507d1c:	00002e20 	.word	0x00002e20
  507d20:	00003748 	.word	0x00003748
  507d24:	0000494c 	.word	0x0000494c
