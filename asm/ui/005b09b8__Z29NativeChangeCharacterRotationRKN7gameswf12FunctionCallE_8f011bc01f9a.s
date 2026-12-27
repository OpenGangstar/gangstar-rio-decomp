/* _Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE
 * NativeChangeCharacterRotation(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29485
 * Address: 0x005b09b8  Size: 0x2f4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29485
 * Status: analysis listing
 */

005b09b8 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE>:
  5b09b8:	e92d4070 	push	{r4, r5, r6, lr}
  5b09bc:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5b09c0:	e5903014 	ldr	r3, [r0, #20]
  5b09c4:	e590200c 	ldr	r2, [r0, #12]
  5b09c8:	e24dd060 	sub	sp, sp, #96	; 0x60
  5b09cc:	e59f42c4 	ldr	r4, [pc, #708]	; 5b0c98 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2e0>
  5b09d0:	e0833083 	add	r3, r3, r3, lsl #1
  5b09d4:	e5922000 	ldr	r2, [r2]
  5b09d8:	e08f4004 	add	r4, pc, r4
  5b09dc:	e0820103 	add	r0, r2, r3, lsl #2
  5b09e0:	eb119e34 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5b09e4:	ed9f7ba5 	vldr	d7, [pc, #660]	; 5b0c80 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2c8>
  5b09e8:	ec410b15 	vmov	d5, r0, r1
  5b09ec:	ee256b07 	fmuld	d6, d5, d7
  5b09f0:	ed9f7ba4 	vldr	d7, [pc, #656]	; 5b0c88 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2d0>
  5b09f4:	ee866b07 	fdivd	d6, d6, d7
  5b09f8:	eeb76bc6 	fcvtsd	s12, d6
  5b09fc:	eeb67b00 	fconstd	d7, #96
  5b0a00:	eeb76ac6 	fcvtds	d6, s12
  5b0a04:	ee268b07 	fmuld	d8, d6, d7
  5b0a08:	ec510b18 	vmov	r0, r1, d8
  5b0a0c:	ebf6ff3a 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  5b0a10:	ec410b19 	vmov	d9, r0, r1
  5b0a14:	ec510b18 	vmov	r0, r1, d8
  5b0a18:	ebf6ff8b 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  5b0a1c:	ed9f6b9b 	vldr	d6, [pc, #620]	; 5b0c90 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2d8>
  5b0a20:	ee295b06 	fmuld	d5, d9, d6
  5b0a24:	ec410b13 	vmov	d3, r0, r1
  5b0a28:	ee234b06 	fmuld	d4, d3, d6
  5b0a2c:	ee347b05 	faddd	d7, d4, d5
  5b0a30:	eef77bc7 	fcvtsd	s15, d7
  5b0a34:	ee342b45 	fsubd	d2, d4, d5
  5b0a38:	edcd7a15 	fsts	s15, [sp, #84]
  5b0a3c:	ee049b46 	fnmacd	d9, d4, d6
  5b0a40:	ee677aa7 	fmuls	s15, s15, s15
  5b0a44:	eeb77bc2 	fcvtsd	s14, d2
  5b0a48:	ee477a07 	fmacs	s15, s14, s14
  5b0a4c:	ed8d7a14 	fsts	s14, [sp, #80]
  5b0a50:	ee053b06 	fmacd	d3, d5, d6
  5b0a54:	eeb79bc9 	fcvtsd	s18, d9
  5b0a58:	ee497a09 	fmacs	s15, s18, s18
  5b0a5c:	ed8d9a16 	fsts	s18, [sp, #88]
  5b0a60:	eeb76bc3 	fcvtsd	s12, d3
  5b0a64:	ee467a06 	fmacs	s15, s12, s12
  5b0a68:	ed8d6a17 	fsts	s12, [sp, #92]
  5b0a6c:	eef57a40 	fcmpzs	s15
  5b0a70:	eef1fa10 	fmstat
  5b0a74:	1a000065 	bne	5b0c10 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x258>
  5b0a78:	e59f321c 	ldr	r3, [pc, #540]	; 5b0c9c <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2e4>
  5b0a7c:	e7943003 	ldr	r3, [r4, r3]
  5b0a80:	e5d33000 	ldrb	r3, [r3]
  5b0a84:	e3530000 	cmp	r3, #0	; 0x0
  5b0a88:	0a000009 	beq	5b0ab4 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0xfc>
  5b0a8c:	e59f320c 	ldr	r3, [pc, #524]	; 5b0ca0 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2e8>
  5b0a90:	e7943003 	ldr	r3, [r4, r3]
  5b0a94:	e5d33000 	ldrb	r3, [r3]
  5b0a98:	e3530000 	cmp	r3, #0	; 0x0
  5b0a9c:	1a000004 	bne	5b0ab4 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0xfc>
  5b0aa0:	e59f31fc 	ldr	r3, [pc, #508]	; 5b0ca4 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2ec>
  5b0aa4:	e7943003 	ldr	r3, [r4, r3]
  5b0aa8:	e5d33000 	ldrb	r3, [r3]
  5b0aac:	e3530000 	cmp	r3, #0	; 0x0
  5b0ab0:	0a00006d 	beq	5b0c6c <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2b4>
  5b0ab4:	e59f21ec 	ldr	r2, [pc, #492]	; 5b0ca8 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2f0>
  5b0ab8:	e3073af0 	movw	r3, #31472	; 0x7af0
  5b0abc:	e3403001 	movt	r3, #1	; 0x1
  5b0ac0:	e7942002 	ldr	r2, [r4, r2]
  5b0ac4:	e5922000 	ldr	r2, [r2]
  5b0ac8:	e7923003 	ldr	r3, [r2, r3]
  5b0acc:	e5932010 	ldr	r2, [r3, #16]
  5b0ad0:	e5923008 	ldr	r3, [r2, #8]
  5b0ad4:	e2433001 	sub	r3, r3, #1	; 0x1
  5b0ad8:	e3530004 	cmp	r3, #4	; 0x4
  5b0adc:	908ff103 	addls	pc, pc, r3, lsl #2
  5b0ae0:	ea000018 	b	5b0b48 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x190>
  5b0ae4:	ea000034 	b	5b0bbc <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x204>
  5b0ae8:	ea000033 	b	5b0bbc <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x204>
  5b0aec:	ea000001 	b	5b0af8 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x140>
  5b0af0:	ea000000 	b	5b0af8 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x140>
  5b0af4:	ea000016 	b	5b0b54 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x19c>
  5b0af8:	ebf77fc3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0afc:	e28d5020 	add	r5, sp, #32	; 0x20
  5b0b00:	e5903014 	ldr	r3, [r0, #20]
  5b0b04:	e593400c 	ldr	r4, [r3, #12]
  5b0b08:	e1a00004 	mov	r0, r4
  5b0b0c:	e5943000 	ldr	r3, [r4]
  5b0b10:	e1a0e00f 	mov	lr, pc
  5b0b14:	e593f070 	ldr	pc, [r3, #112]
  5b0b18:	e28dc010 	add	ip, sp, #16	; 0x10
  5b0b1c:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  5b0b20:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  5b0b24:	e5943000 	ldr	r3, [r4]
  5b0b28:	e1a00005 	mov	r0, r5
  5b0b2c:	e28d1050 	add	r1, sp, #80	; 0x50
  5b0b30:	e1a0200c 	mov	r2, ip
  5b0b34:	e5936084 	ldr	r6, [r3, #132]
  5b0b38:	ebfbc975 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  5b0b3c:	e1a00004 	mov	r0, r4
  5b0b40:	e1a01005 	mov	r1, r5
  5b0b44:	e12fff36 	blx	r6
  5b0b48:	e28dd060 	add	sp, sp, #96	; 0x60
  5b0b4c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5b0b50:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b0b54:	e5924018 	ldr	r4, [r2, #24]
  5b0b58:	e3540000 	cmp	r4, #0	; 0x0
  5b0b5c:	0afffff9 	beq	5b0b48 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x190>
  5b0b60:	e5943000 	ldr	r3, [r4]
  5b0b64:	e1a00004 	mov	r0, r4
  5b0b68:	e1a0e00f 	mov	lr, pc
  5b0b6c:	e593f070 	ldr	pc, [r3, #112]
  5b0b70:	e28dc010 	add	ip, sp, #16	; 0x10
  5b0b74:	e28d5030 	add	r5, sp, #48	; 0x30
  5b0b78:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  5b0b7c:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  5b0b80:	e5943000 	ldr	r3, [r4]
  5b0b84:	e1a0200c 	mov	r2, ip
  5b0b88:	e1a00005 	mov	r0, r5
  5b0b8c:	e28d1050 	add	r1, sp, #80	; 0x50
  5b0b90:	e5936084 	ldr	r6, [r3, #132]
  5b0b94:	ebfbc95e 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  5b0b98:	e1a00004 	mov	r0, r4
  5b0b9c:	e1a01005 	mov	r1, r5
  5b0ba0:	e12fff36 	blx	r6
  5b0ba4:	e1a00004 	mov	r0, r4
  5b0ba8:	e5943000 	ldr	r3, [r4]
  5b0bac:	e3a0100f 	mov	r1, #15	; 0xf
  5b0bb0:	e1a0e00f 	mov	lr, pc
  5b0bb4:	e593f0c0 	ldr	pc, [r3, #192]
  5b0bb8:	eaffffe2 	b	5b0b48 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x190>
  5b0bbc:	ebf77f92 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0bc0:	e1a0500d 	mov	r5, sp
  5b0bc4:	e590301c 	ldr	r3, [r0, #28]
  5b0bc8:	e593400c 	ldr	r4, [r3, #12]
  5b0bcc:	e1a00004 	mov	r0, r4
  5b0bd0:	e5943000 	ldr	r3, [r4]
  5b0bd4:	e1a0e00f 	mov	lr, pc
  5b0bd8:	e593f070 	ldr	pc, [r3, #112]
  5b0bdc:	e28dc010 	add	ip, sp, #16	; 0x10
  5b0be0:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  5b0be4:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  5b0be8:	e5943000 	ldr	r3, [r4]
  5b0bec:	e1a0000d 	mov	r0, sp
  5b0bf0:	e28d1050 	add	r1, sp, #80	; 0x50
  5b0bf4:	e1a0200c 	mov	r2, ip
  5b0bf8:	e5936084 	ldr	r6, [r3, #132]
  5b0bfc:	ebfbc944 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  5b0c00:	e1a00004 	mov	r0, r4
  5b0c04:	e1a0100d 	mov	r1, sp
  5b0c08:	e12fff36 	blx	r6
  5b0c0c:	eaffffcd 	b	5b0b48 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x190>
  5b0c10:	eeb17ae7 	fsqrts	s14, s15
  5b0c14:	eeb47a47 	fcmps	s14, s14
  5b0c18:	eef1fa10 	fmstat
  5b0c1c:	1a00000e 	bne	5b0c5c <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x2a4>
  5b0c20:	eef77a00 	fconsts	s15, #112
  5b0c24:	eddd6a14 	flds	s13, [sp, #80]
  5b0c28:	eec77a87 	fdivs	s15, s15, s14
  5b0c2c:	ed9d7a17 	flds	s14, [sp, #92]
  5b0c30:	ee666aa7 	fmuls	s13, s13, s15
  5b0c34:	ee277a27 	fmuls	s14, s14, s15
  5b0c38:	edcd6a14 	fsts	s13, [sp, #80]
  5b0c3c:	eddd6a16 	flds	s13, [sp, #88]
  5b0c40:	ed8d7a17 	fsts	s14, [sp, #92]
  5b0c44:	ed9d7a15 	flds	s14, [sp, #84]
  5b0c48:	ee277a27 	fmuls	s14, s14, s15
  5b0c4c:	ee667aa7 	fmuls	s15, s13, s15
  5b0c50:	ed8d7a15 	fsts	s14, [sp, #84]
  5b0c54:	edcd7a16 	fsts	s15, [sp, #88]
  5b0c58:	eaffff86 	b	5b0a78 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0xc0>
  5b0c5c:	ee170a90 	fmrs	r0, s15
  5b0c60:	ebf6fef0 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5b0c64:	ee070a10 	fmsr	s14, r0
  5b0c68:	eaffffec 	b	5b0c20 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x268>
  5b0c6c:	ebf77f66 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b0c70:	e28d5040 	add	r5, sp, #64	; 0x40
  5b0c74:	e5903018 	ldr	r3, [r0, #24]
  5b0c78:	eaffffa1 	b	5b0b04 <_Z29NativeChangeCharacterRotationRKN7gameswf12FunctionCallE+0x14c>
  5b0c7c:	e320f000 	nop	{0}
  5b0c80:	60000000 	.word	0x60000000
  5b0c84:	400921fb 	.word	0x400921fb
  5b0c88:	00000000 	.word	0x00000000
  5b0c8c:	40668000 	.word	0x40668000
  5b0c90:	00000000 	.word	0x00000000
  5b0c94:	00000000 	.word	0x00000000
  5b0c98:	008d4acc 	.word	0x008d4acc
  5b0c9c:	00003ec8 	.word	0x00003ec8
  5b0ca0:	00001460 	.word	0x00001460
  5b0ca4:	000006b4 	.word	0x000006b4
  5b0ca8:	000047e0 	.word	0x000047e0
