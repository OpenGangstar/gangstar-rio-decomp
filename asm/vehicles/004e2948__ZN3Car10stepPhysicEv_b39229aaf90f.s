/* _ZN3Car10stepPhysicEv
 * Car::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24899
 * Address: 0x004e2948  Size: 0xa68
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 24899
 * Status: analysis listing
 */

004e2948 <_ZN3Car10stepPhysicEv>:
  4e2948:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4e294c:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  4e2950:	e5903024 	ldr	r3, [r0, #36]
  4e2954:	e59052e0 	ldr	r5, [r0, #736]
  4e2958:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4e295c:	e59fa444 	ldr	sl, [pc, #1092]	; 4e2da8 <_ZN3Car10stepPhysicEv+0x460>
  4e2960:	e3530000 	cmp	r3, #0	; 0x0
  4e2964:	e1a04000 	mov	r4, r0
  4e2968:	e2858050 	add	r8, r5, #80	; 0x50
  4e296c:	e08fa00a 	add	sl, pc, sl
  4e2970:	e28560a0 	add	r6, r5, #160	; 0xa0
  4e2974:	e28570f0 	add	r7, r5, #240	; 0xf0
  4e2978:	0a000256 	beq	4e32d8 <_ZN3Car10stepPhysicEv+0x990>
  4e297c:	e1a00003 	mov	r0, r3
  4e2980:	e5933000 	ldr	r3, [r3]
  4e2984:	e1a0e00f 	mov	lr, pc
  4e2988:	e593f050 	ldr	pc, [r3, #80]
  4e298c:	ed946a5f 	flds	s12, [r4, #380]
  4e2990:	edd46a5e 	flds	s13, [r4, #376]
  4e2994:	ed947a60 	flds	s14, [r4, #384]
  4e2998:	edd44ab7 	flds	s9, [r4, #732]
  4e299c:	e5943184 	ldr	r3, [r4, #388]
  4e29a0:	eddf5afb 	flds	s11, [pc, #1004]
  4e29a4:	edd07a04 	flds	s15, [r0, #16]
  4e29a8:	ee667a27 	fmuls	s15, s12, s15
  4e29ac:	ed904a00 	flds	s8, [r0]
  4e29b0:	ed905a08 	flds	s10, [r0, #32]
  4e29b4:	ee467a84 	fmacs	s15, s13, s8
  4e29b8:	ee477a05 	fmacs	s15, s14, s10
  4e29bc:	edc47a45 	fsts	s15, [r4, #276]
  4e29c0:	edd07a05 	flds	s15, [r0, #20]
  4e29c4:	ee667a27 	fmuls	s15, s12, s15
  4e29c8:	ed904a01 	flds	s8, [r0, #4]
  4e29cc:	ed905a09 	flds	s10, [r0, #36]
  4e29d0:	ee467a84 	fmacs	s15, s13, s8
  4e29d4:	ee477a05 	fmacs	s15, s14, s10
  4e29d8:	edc47a46 	fsts	s15, [r4, #280]
  4e29dc:	edd07a06 	flds	s15, [r0, #24]
  4e29e0:	ee667a27 	fmuls	s15, s12, s15
  4e29e4:	ed905a02 	flds	s10, [r0, #8]
  4e29e8:	ed906a0a 	flds	s12, [r0, #40]
  4e29ec:	ee467a85 	fmacs	s15, s13, s10
  4e29f0:	ee477a06 	fmacs	s15, s14, s12
  4e29f4:	edc47a47 	fsts	s15, [r4, #284]
  4e29f8:	ed987a05 	flds	s14, [r8, #20]
  4e29fc:	ed955a05 	flds	s10, [r5, #20]
  4e2a00:	ee355a07 	fadds	s10, s10, s14
  4e2a04:	ed964a05 	flds	s8, [r6, #20]
  4e2a08:	edd76a05 	flds	s13, [r7, #20]
  4e2a0c:	ed936a03 	flds	s12, [r3, #12]
  4e2a10:	ed937a04 	flds	s14, [r3, #16]
  4e2a14:	ee355a04 	fadds	s10, s10, s8
  4e2a18:	ee355a26 	fadds	s10, s10, s13
  4e2a1c:	eef86ae4 	fsitos	s13, s9
  4e2a20:	eec56a26 	fdivs	s13, s10, s13
  4e2a24:	ee266a25 	fmuls	s12, s12, s11
  4e2a28:	ee277a25 	fmuls	s14, s14, s11
  4e2a2c:	ed8d6a1b 	fsts	s12, [sp, #108]
  4e2a30:	ee767ae7 	fsubs	s15, s13, s15
  4e2a34:	ed8d7a1c 	fsts	s14, [sp, #112]
  4e2a38:	edcd7a1d 	fsts	s15, [sp, #116]
  4e2a3c:	eef67a00 	fconsts	s15, #96
  4e2a40:	edd74a03 	flds	s9, [r7, #12]
  4e2a44:	edd75a04 	flds	s11, [r7, #16]
  4e2a48:	edd61a03 	flds	s3, [r6, #12]
  4e2a4c:	edd62a04 	flds	s5, [r6, #16]
  4e2a50:	ed984a03 	flds	s8, [r8, #12]
  4e2a54:	ed985a04 	flds	s10, [r8, #16]
  4e2a58:	ed951a03 	flds	s2, [r5, #12]
  4e2a5c:	ed952a04 	flds	s4, [r5, #16]
  4e2a60:	edd76a05 	flds	s13, [r7, #20]
  4e2a64:	edd63a05 	flds	s7, [r6, #20]
  4e2a68:	ed986a05 	flds	s12, [r8, #20]
  4e2a6c:	ed953a05 	flds	s6, [r5, #20]
  4e2a70:	ee740aa1 	fadds	s1, s9, s3
  4e2a74:	ee357aa2 	fadds	s14, s11, s5
  4e2a78:	ee608aa7 	fmuls	s17, s1, s15
  4e2a7c:	ee278a27 	fmuls	s16, s14, s15
  4e2a80:	ee740a01 	fadds	s1, s8, s2
  4e2a84:	ee357a02 	fadds	s14, s10, s4
  4e2a88:	ee508aa7 	fmscs	s17, s1, s15
  4e2a8c:	ee178a27 	fmscs	s16, s14, s15
  4e2a90:	ee367aa3 	fadds	s14, s13, s7
  4e2a94:	ee27aa27 	fmuls	s20, s14, s15
  4e2a98:	ee367a03 	fadds	s14, s12, s6
  4e2a9c:	ee28baa8 	fmuls	s22, s17, s17
  4e2aa0:	ee68ba08 	fmuls	s23, s16, s16
  4e2aa4:	ee17aa27 	fmscs	s20, s14, s15
  4e2aa8:	ee3b7a2b 	fadds	s14, s22, s23
  4e2aac:	ee0a7a0a 	fmacs	s14, s20, s20
  4e2ab0:	ee711a21 	fadds	s3, s2, s3
  4e2ab4:	ee722a22 	fadds	s5, s4, s5
  4e2ab8:	ee733a23 	fadds	s7, s6, s7
  4e2abc:	ee619aa7 	fmuls	s19, s3, s15
  4e2ac0:	ee229aa7 	fmuls	s18, s5, s15
  4e2ac4:	ee63aaa7 	fmuls	s21, s7, s15
  4e2ac8:	ee744a24 	fadds	s9, s8, s9
  4e2acc:	ee755a25 	fadds	s11, s10, s11
  4e2ad0:	ee766a26 	fadds	s13, s12, s13
  4e2ad4:	eeb57a40 	fcmpzs	s14
  4e2ad8:	ee56aaa7 	fmscs	s21, s13, s15
  4e2adc:	eef1fa10 	fmstat
  4e2ae0:	ee549aa7 	fmscs	s19, s9, s15
  4e2ae4:	ee159aa7 	fmscs	s18, s11, s15
  4e2ae8:	1a000193 	bne	4e313c <_ZN3Car10stepPhysicEv+0x7f4>
  4e2aec:	ee29caa9 	fmuls	s24, s19, s19
  4e2af0:	ee69ca09 	fmuls	s25, s18, s18
  4e2af4:	ee7c7a2c 	fadds	s15, s24, s25
  4e2af8:	ee4a7aaa 	fmacs	s15, s21, s21
  4e2afc:	eef57a40 	fcmpzs	s15
  4e2b00:	eef1fa10 	fmstat
  4e2b04:	1a000180 	bne	4e310c <_ZN3Car10stepPhysicEv+0x7c4>
  4e2b08:	ee697a8a 	fmuls	s15, s19, s20
  4e2b0c:	ee6a6a88 	fmuls	s13, s21, s16
  4e2b10:	ee5a7aa8 	fmscs	s15, s21, s17
  4e2b14:	ee596a0a 	fmscs	s13, s18, s20
  4e2b18:	edcd7a19 	fsts	s15, [sp, #100]
  4e2b1c:	ee297a28 	fmuls	s14, s18, s17
  4e2b20:	edcd6a18 	fsts	s13, [sp, #96]
  4e2b24:	ee677aa7 	fmuls	s15, s15, s15
  4e2b28:	ee197a88 	fmscs	s14, s19, s16
  4e2b2c:	ee467aa6 	fmacs	s15, s13, s13
  4e2b30:	ed8d7a1a 	fsts	s14, [sp, #104]
  4e2b34:	ee477a07 	fmacs	s15, s14, s14
  4e2b38:	eef57a40 	fcmpzs	s15
  4e2b3c:	eef1fa10 	fmstat
  4e2b40:	1a000161 	bne	4e30cc <_ZN3Car10stepPhysicEv+0x784>
  4e2b44:	e28d0054 	add	r0, sp, #84	; 0x54
  4e2b48:	e1a01004 	mov	r1, r4
  4e2b4c:	e5943000 	ldr	r3, [r4]
  4e2b50:	e5945184 	ldr	r5, [r4, #388]
  4e2b54:	e1a0e00f 	mov	lr, pc
  4e2b58:	e593f06c 	ldr	pc, [r3, #108]
  4e2b5c:	eddf7a8c 	flds	s15, [pc, #560]
  4e2b60:	ed9d7a17 	flds	s14, [sp, #92]
  4e2b64:	eec76a27 	fdivs	s13, s14, s15
  4e2b68:	e28d2060 	add	r2, sp, #96	; 0x60
  4e2b6c:	e1a00005 	mov	r0, r5
  4e2b70:	ee161a90 	fmrs	r1, s13
  4e2b74:	eb121cdb 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4e2b78:	eebd7aca 	ftosizs	s14, s20
  4e2b7c:	eddf7a85 	flds	s15, [pc, #532]
  4e2b80:	ee172a10 	fmrs	r2, s14
  4e2b84:	e3520000 	cmp	r2, #0	; 0x0
  4e2b88:	b2622000 	rsblt	r2, r2, #0	; 0x0
  4e2b8c:	ee072a10 	fmsr	s14, r2
  4e2b90:	eeb87ac7 	fsitos	s14, s14
  4e2b94:	eeb47ae7 	fcmpes	s14, s15
  4e2b98:	eef1fa10 	fmstat
  4e2b9c:	da00000b 	ble	4e2bd0 <_ZN3Car10stepPhysicEv+0x288>
  4e2ba0:	e59422e0 	ldr	r2, [r4, #736]
  4e2ba4:	e3a03000 	mov	r3, #0	; 0x0
  4e2ba8:	eddf7a7b 	flds	s15, [pc, #492]
  4e2bac:	e5c23034 	strb	r3, [r2, #52]
  4e2bb0:	e59422e0 	ldr	r2, [r4, #736]
  4e2bb4:	e5c23084 	strb	r3, [r2, #132]
  4e2bb8:	e59422e0 	ldr	r2, [r4, #736]
  4e2bbc:	e5c230d4 	strb	r3, [r2, #212]
  4e2bc0:	e59422e0 	ldr	r2, [r4, #736]
  4e2bc4:	e5c23124 	strb	r3, [r2, #292]
  4e2bc8:	ee173a90 	fmrs	r3, s15
  4e2bcc:	e58436d4 	str	r3, [r4, #1748]
  4e2bd0:	ee3bba2b 	fadds	s22, s22, s23
  4e2bd4:	ed9fea78 	flds	s28, [pc, #480]
  4e2bd8:	ee3bba0e 	fadds	s22, s22, s28
  4e2bdc:	eeb4ba4e 	fcmps	s22, s28
  4e2be0:	eef1fa10 	fmstat
  4e2be4:	0ef0da68 	fcpyseq	s27, s17
  4e2be8:	0eb0da48 	fcpyseq	s26, s16
  4e2bec:	1a000119 	bne	4e3058 <_ZN3Car10stepPhysicEv+0x710>
  4e2bf0:	ee7cca2c 	fadds	s25, s24, s25
  4e2bf4:	ed9fca70 	flds	s24, [pc, #448]
  4e2bf8:	ee7cca8c 	fadds	s25, s25, s24
  4e2bfc:	eef4ca4c 	fcmps	s25, s24
  4e2c00:	eef1fa10 	fmstat
  4e2c04:	0ef0ba69 	fcpyseq	s23, s19
  4e2c08:	0eb0ba49 	fcpyseq	s22, s18
  4e2c0c:	1a000123 	bne	4e30a0 <_ZN3Car10stepPhysicEv+0x758>
  4e2c10:	e59437d0 	ldr	r3, [r4, #2000]
  4e2c14:	e3530000 	cmp	r3, #0	; 0x0
  4e2c18:	da000009 	ble	4e2c44 <_ZN3Car10stepPhysicEv+0x2fc>
  4e2c1c:	e59437dc 	ldr	r3, [r4, #2012]
  4e2c20:	e5933000 	ldr	r3, [r3]
  4e2c24:	e3530000 	cmp	r3, #0	; 0x0
  4e2c28:	0a000005 	beq	4e2c44 <_ZN3Car10stepPhysicEv+0x2fc>
  4e2c2c:	e5943000 	ldr	r3, [r4]
  4e2c30:	e1a00004 	mov	r0, r4
  4e2c34:	e1a0e00f 	mov	lr, pc
  4e2c38:	e593f154 	ldr	pc, [r3, #340]
  4e2c3c:	e3500000 	cmp	r0, #0	; 0x0
  4e2c40:	1a00009b 	bne	4e2eb4 <_ZN3Car10stepPhysicEv+0x56c>
  4e2c44:	ee6d7a08 	fmuls	s15, s26, s16
  4e2c48:	ee4d7aa8 	fmacs	s15, s27, s17
  4e2c4c:	ee4e7a0a 	fmacs	s15, s28, s20
  4e2c50:	eeb77a00 	fconsts	s14, #112
  4e2c54:	eef47ac7 	fcmpes	s15, s14
  4e2c58:	eef1fa10 	fmstat
  4e2c5c:	da00008e 	ble	4e2e9c <_ZN3Car10stepPhysicEv+0x554>
  4e2c60:	eddfca55 	flds	s25, [pc, #340]
  4e2c64:	ee6b7a09 	fmuls	s15, s22, s18
  4e2c68:	ee4b7aa9 	fmacs	s15, s23, s19
  4e2c6c:	ee4c7a2a 	fmacs	s15, s24, s21
  4e2c70:	eeb77a00 	fconsts	s14, #112
  4e2c74:	eef47ac7 	fcmpes	s15, s14
  4e2c78:	eef1fa10 	fmstat
  4e2c7c:	cef07a47 	fcpysgt	s15, s14
  4e2c80:	ca000003 	bgt	4e2c94 <_ZN3Car10stepPhysicEv+0x34c>
  4e2c84:	eebf7a00 	fconsts	s14, #240
  4e2c88:	eef47a47 	fcmps	s15, s14
  4e2c8c:	eef1fa10 	fmstat
  4e2c90:	4ef07a47 	fcpysmi	s15, s14
  4e2c94:	ee170a90 	fmrs	r0, s15
  4e2c98:	ebfa378d 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4e2c9c:	ed9f7a46 	flds	s14, [pc, #280]
  4e2ca0:	ee687a07 	fmuls	s15, s16, s14
  4e2ca4:	e5943184 	ldr	r3, [r4, #388]
  4e2ca8:	ed9f8a3c 	flds	s16, [pc, #240]
  4e2cac:	ee487a87 	fmacs	s15, s17, s14
  4e2cb0:	ee0b0a10 	fmsr	s22, r0
  4e2cb4:	e1a00004 	mov	r0, r4
  4e2cb8:	ee37aa8a 	fadds	s20, s15, s20
  4e2cbc:	eeb4aac7 	fcmpes	s20, s14
  4e2cc0:	ed9f7a3d 	flds	s14, [pc, #244]
  4e2cc4:	ed9faa3c 	flds	s20, [pc, #240]
  4e2cc8:	ee697a07 	fmuls	s15, s18, s14
  4e2ccc:	eef1fa10 	fmstat
  4e2cd0:	ee497a87 	fmacs	s15, s19, s14
  4e2cd4:	ee77aaaa 	fadds	s21, s15, s21
  4e2cd8:	eddf7a31 	flds	s15, [pc, #196]
  4e2cdc:	eef4aac7 	fcmpes	s21, s14
  4e2ce0:	ed937a14 	flds	s14, [r3, #80]
  4e2ce4:	ee677a27 	fmuls	s15, s14, s15
  4e2ce8:	ee676a88 	fmuls	s13, s15, s16
  4e2cec:	edc47ab4 	fsts	s15, [r4, #720]
  4e2cf0:	ee161a90 	fmrs	r1, s13
  4e2cf4:	cef1ca6c 	fnegsgt	s25, s25
  4e2cf8:	eef1fa10 	fmstat
  4e2cfc:	4eb1ba4b 	fnegsmi	s22, s22
  4e2d00:	eb05056e 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4e2d04:	edd47ab4 	flds	s15, [r4, #720]
  4e2d08:	ee677a88 	fmuls	s15, s15, s16
  4e2d0c:	eef69a00 	fconsts	s19, #96
  4e2d10:	ee678aa9 	fmuls	s17, s15, s19
  4e2d14:	ee180a90 	fmrs	r0, s17
  4e2d18:	ee2c9aa9 	fmuls	s18, s25, s19
  4e2d1c:	ebfa3949 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e2d20:	ee080a10 	fmsr	s16, r0
  4e2d24:	ee180a90 	fmrs	r0, s17
  4e2d28:	ebfa3859 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e2d2c:	ee687a0a 	fmuls	s15, s16, s20
  4e2d30:	ed8d8a13 	fsts	s16, [sp, #76]
  4e2d34:	edcd7a12 	fsts	s15, [sp, #72]
  4e2d38:	edcd7a11 	fsts	s15, [sp, #68]
  4e2d3c:	ee6b8a29 	fmuls	s17, s22, s19
  4e2d40:	e58d0050 	str	r0, [sp, #80]
  4e2d44:	ee190a10 	fmrs	r0, s18
  4e2d48:	ebfa393e 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e2d4c:	ee090a90 	fmsr	s19, r0
  4e2d50:	ee190a10 	fmrs	r0, s18
  4e2d54:	ebfa384e 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e2d58:	ee298a8a 	fmuls	s16, s19, s20
  4e2d5c:	edcd9a0d 	fsts	s19, [sp, #52]
  4e2d60:	ed8d8a0f 	fsts	s16, [sp, #60]
  4e2d64:	ed8d8a0e 	fsts	s16, [sp, #56]
  4e2d68:	e58d0040 	str	r0, [sp, #64]
  4e2d6c:	ee180a90 	fmrs	r0, s17
  4e2d70:	ebfa3934 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e2d74:	ee090a10 	fmsr	s18, r0
  4e2d78:	ee180a90 	fmrs	r0, s17
  4e2d7c:	ebfa3844 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e2d80:	ee298a0a 	fmuls	s16, s18, s20
  4e2d84:	e5945024 	ldr	r5, [r4, #36]
  4e2d88:	ed8d9a0a 	fsts	s18, [sp, #40]
  4e2d8c:	e3550000 	cmp	r5, #0	; 0x0
  4e2d90:	ea00000a 	b	4e2dc0 <_ZN3Car10stepPhysicEv+0x478>
  4e2d94:	42c80000 	.word	0x42c80000
  4e2d98:	3f733333 	.word	0x3f733333
  4e2d9c:	447a0000 	.word	0x447a0000
  4e2da0:	3c8efa35 	.word	0x3c8efa35
  4e2da4:	42652ee0 	.word	0x42652ee0
  4e2da8:	009a2b38 	.word	0x009a2b38
  4e2dac:	00003748 	.word	0x00003748
  4e2db0:	3c23d70a 	.word	0x3c23d70a
  4e2db4:	3e4ccccd 	.word	0x3e4ccccd
  4e2db8:	3f860a92 	.word	0x3f860a92
  4e2dbc:	00000000 	.word	0x00000000
  4e2dc0:	ed8d8a0b 	fsts	s16, [sp, #44]
  4e2dc4:	ed8d8a09 	fsts	s16, [sp, #36]
  4e2dc8:	e58d0030 	str	r0, [sp, #48]
  4e2dcc:	0a00014b 	beq	4e3300 <_ZN3Car10stepPhysicEv+0x9b8>
  4e2dd0:	e5953000 	ldr	r3, [r5]
  4e2dd4:	e28d7014 	add	r7, sp, #20	; 0x14
  4e2dd8:	e1a00007 	mov	r0, r7
  4e2ddc:	e28d1044 	add	r1, sp, #68	; 0x44
  4e2de0:	e28d2034 	add	r2, sp, #52	; 0x34
  4e2de4:	e28d6004 	add	r6, sp, #4	; 0x4
  4e2de8:	e59380a0 	ldr	r8, [r3, #160]
  4e2dec:	ebff00c8 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4e2df0:	e1a01007 	mov	r1, r7
  4e2df4:	e28d2024 	add	r2, sp, #36	; 0x24
  4e2df8:	e1a00006 	mov	r0, r6
  4e2dfc:	ebff00c4 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4e2e00:	e1a00005 	mov	r0, r5
  4e2e04:	e1a01006 	mov	r1, r6
  4e2e08:	e12fff38 	blx	r8
  4e2e0c:	e5943024 	ldr	r3, [r4, #36]
  4e2e10:	e3530000 	cmp	r3, #0	; 0x0
  4e2e14:	0a000143 	beq	4e3328 <_ZN3Car10stepPhysicEv+0x9e0>
  4e2e18:	e28d506c 	add	r5, sp, #108	; 0x6c
  4e2e1c:	e1a00003 	mov	r0, r3
  4e2e20:	e1a01005 	mov	r1, r5
  4e2e24:	e5933000 	ldr	r3, [r3]
  4e2e28:	e1a0e00f 	mov	lr, pc
  4e2e2c:	e593f0a8 	ldr	pc, [r3, #168]
  4e2e30:	e5940024 	ldr	r0, [r4, #36]
  4e2e34:	e3500000 	cmp	r0, #0	; 0x0
  4e2e38:	0a000144 	beq	4e3350 <_ZN3Car10stepPhysicEv+0xa08>
  4e2e3c:	e3a01000 	mov	r1, #0	; 0x0
  4e2e40:	eb06d7ae 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4e2e44:	e59437d0 	ldr	r3, [r4, #2000]
  4e2e48:	e3530000 	cmp	r3, #0	; 0x0
  4e2e4c:	da000006 	ble	4e2e6c <_ZN3Car10stepPhysicEv+0x524>
  4e2e50:	e51f70ac 	ldr	r7, [pc, #-172]	; 4e2dac <_ZN3Car10stepPhysicEv+0x464>
  4e2e54:	e59437dc 	ldr	r3, [r4, #2012]
  4e2e58:	e79a6007 	ldr	r6, [sl, r7]
  4e2e5c:	e5930000 	ldr	r0, [r3]
  4e2e60:	e5963000 	ldr	r3, [r6]
  4e2e64:	e1500003 	cmp	r0, r3
  4e2e68:	0a0000ed 	beq	4e3224 <_ZN3Car10stepPhysicEv+0x8dc>
  4e2e6c:	ed9d7a1c 	flds	s14, [sp, #112]
  4e2e70:	eddd7a1d 	flds	s15, [sp, #116]
  4e2e74:	eddd6a1b 	flds	s13, [sp, #108]
  4e2e78:	ee173a10 	fmrs	r3, s14
  4e2e7c:	ee162a90 	fmrs	r2, s13
  4e2e80:	e58435c0 	str	r3, [r4, #1472]
  4e2e84:	e58425bc 	str	r2, [r4, #1468]
  4e2e88:	ee172a90 	fmrs	r2, s15
  4e2e8c:	e58425c4 	str	r2, [r4, #1476]
  4e2e90:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4e2e94:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  4e2e98:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4e2e9c:	eebf7a00 	fconsts	s14, #240
  4e2ea0:	eef47ac7 	fcmpes	s15, s14
  4e2ea4:	eef1fa10 	fmstat
  4e2ea8:	5a00005e 	bpl	4e3028 <_ZN3Car10stepPhysicEv+0x6e0>
  4e2eac:	ed5fca3f 	flds	s25, [pc, #-252]
  4e2eb0:	eaffff6b 	b	4e2c64 <_ZN3Car10stepPhysicEv+0x31c>
  4e2eb4:	ed947a52 	flds	s14, [r4, #328]
  4e2eb8:	ee677a07 	fmuls	s15, s14, s14
  4e2ebc:	ed946a51 	flds	s12, [r4, #324]
  4e2ec0:	edd46a53 	flds	s13, [r4, #332]
  4e2ec4:	ee467a06 	fmacs	s15, s12, s12
  4e2ec8:	ee467aa6 	fmacs	s15, s13, s13
  4e2ecc:	eef57a40 	fcmpzs	s15
  4e2ed0:	eef1fa10 	fmstat
  4e2ed4:	0affff5a 	beq	4e2c44 <_ZN3Car10stepPhysicEv+0x2fc>
  4e2ed8:	ee277a0b 	fmuls	s14, s14, s22
  4e2edc:	edd44a26 	flds	s9, [r4, #152]
  4e2ee0:	e5d4350c 	ldrb	r3, [r4, #1292]
  4e2ee4:	e2842e51 	add	r2, r4, #1296	; 0x510
  4e2ee8:	ed925a00 	flds	s10, [r2]
  4e2eec:	ee067a2b 	fmacs	s14, s12, s23
  4e2ef0:	ed1f6a52 	flds	s12, [pc, #-328]
  4e2ef4:	ee067a8c 	fmacs	s14, s13, s24
  4e2ef8:	eef47ac6 	fcmpes	s15, s12
  4e2efc:	eef1fa10 	fmstat
  4e2f00:	ce676a07 	fmulsgt	s13, s14, s14
  4e2f04:	dd5f5a54 	fldsle	s11, [pc, #-336]
  4e2f08:	cec65aa7 	fdivsgt	s11, s13, s15
  4e2f0c:	edd46a3d 	flds	s13, [r4, #244]
  4e2f10:	eef77a00 	fconsts	s15, #112
  4e2f14:	eebf6a00 	fconsts	s12, #240
  4e2f18:	eec46aa6 	fdivs	s13, s9, s13
  4e2f1c:	eeb57ac0 	fcmpezs	s14
  4e2f20:	ee774ae5 	fsubs	s9, s15, s11
  4e2f24:	eef1fa10 	fmstat
  4e2f28:	beb07a46 	fcpyslt	s14, s12
  4e2f2c:	aeb07a67 	fcpysge	s14, s15
  4e2f30:	e3530000 	cmp	r3, #0	; 0x0
  4e2f34:	0eb04a67 	fcpyseq	s8, s15
  4e2f38:	1eb04a46 	fcpysne	s8, s12
  4e2f3c:	ee644a24 	fmuls	s9, s8, s9
  4e2f40:	ee245a85 	fmuls	s10, s9, s10
  4e2f44:	ee656a26 	fmuls	s13, s10, s13
  4e2f48:	eef46ae7 	fcmpes	s13, s15
  4e2f4c:	ee277a25 	fmuls	s14, s14, s11
  4e2f50:	eef1fa10 	fmstat
  4e2f54:	cef06a67 	fcpysgt	s13, s15
  4e2f58:	ca000002 	bgt	4e2f68 <_ZN3Car10stepPhysicEv+0x620>
  4e2f5c:	eef46a46 	fcmps	s13, s12
  4e2f60:	eef1fa10 	fmstat
  4e2f64:	4ef06a46 	fcpysmi	s13, s12
  4e2f68:	ee377a07 	fadds	s14, s14, s14
  4e2f6c:	e2843e83 	add	r3, r4, #2096	; 0x830
  4e2f70:	e2833004 	add	r3, r3, #4	; 0x4
  4e2f74:	edd37a00 	flds	s15, [r3]
  4e2f78:	ee377a26 	fadds	s14, s14, s13
  4e2f7c:	eef76a00 	fconsts	s13, #112
  4e2f80:	eeb47ae6 	fcmpes	s14, s13
  4e2f84:	eef1fa10 	fmstat
  4e2f88:	ceb07a66 	fcpysgt	s14, s13
  4e2f8c:	ca000003 	bgt	4e2fa0 <_ZN3Car10stepPhysicEv+0x658>
  4e2f90:	eeff6a00 	fconsts	s13, #240
  4e2f94:	eeb47a66 	fcmps	s14, s13
  4e2f98:	eef1fa10 	fmstat
  4e2f9c:	4eb07a66 	fcpysmi	s14, s13
  4e2fa0:	ee377a67 	fsubs	s14, s14, s15
  4e2fa4:	ed1f6a7e 	flds	s12, [pc, #-504]
  4e2fa8:	e2842e83 	add	r2, r4, #2096	; 0x830
  4e2fac:	edd26a00 	flds	s13, [r2]
  4e2fb0:	ee877a06 	fdivs	s14, s14, s12
  4e2fb4:	ee477a26 	fmacs	s15, s14, s13
  4e2fb8:	eeb77a00 	fconsts	s14, #112
  4e2fbc:	eef47ac7 	fcmpes	s15, s14
  4e2fc0:	eef1fa10 	fmstat
  4e2fc4:	cef07a47 	fcpysgt	s15, s14
  4e2fc8:	ca000003 	bgt	4e2fdc <_ZN3Car10stepPhysicEv+0x694>
  4e2fcc:	eebf7a00 	fconsts	s14, #240
  4e2fd0:	eef47a47 	fcmps	s15, s14
  4e2fd4:	eef1fa10 	fmstat
  4e2fd8:	4ef07a47 	fcpysmi	s15, s14
  4e2fdc:	e59432c4 	ldr	r3, [r4, #708]
  4e2fe0:	ee172a90 	fmrs	r2, s15
  4e2fe4:	e5842834 	str	r2, [r4, #2100]
  4e2fe8:	e3530003 	cmp	r3, #3	; 0x3
  4e2fec:	0affff14 	beq	4e2c44 <_ZN3Car10stepPhysicEv+0x2fc>
  4e2ff0:	e59437d0 	ldr	r3, [r4, #2000]
  4e2ff4:	e3530000 	cmp	r3, #0	; 0x0
  4e2ff8:	d3a00000 	movle	r0, #0	; 0x0
  4e2ffc:	c59437dc 	ldrgt	r3, [r4, #2012]
  4e3000:	cef17a67 	fnegsgt	s15, s15
  4e3004:	d1a03000 	movle	r3, r0
  4e3008:	c5933000 	ldrgt	r3, [r3]
  4e300c:	def17a67 	fnegsle	s15, s15
  4e3010:	ce171a90 	fmrsgt	r1, s15
  4e3014:	c1a00003 	movgt	r0, r3
  4e3018:	e59326ac 	ldr	r2, [r3, #1708]
  4e301c:	de171a90 	fmrsle	r1, s15
  4e3020:	eb0254d8 	bl	578388 <_ZN9Character4leanEff>
  4e3024:	eaffff06 	b	4e2c44 <_ZN3Car10stepPhysicEv+0x2fc>
  4e3028:	ee170a90 	fmrs	r0, s15
  4e302c:	ebfa36a8 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4e3030:	ed5f7aa0 	flds	s15, [pc, #-640]
  4e3034:	ee0c0a90 	fmsr	s25, r0
  4e3038:	eef4cae7 	fcmpes	s25, s15
  4e303c:	eef1fa10 	fmstat
  4e3040:	caffff99 	bgt	4e2eac <_ZN3Car10stepPhysicEv+0x564>
  4e3044:	eef5ca40 	fcmpzs	s25
  4e3048:	ed5f7aa5 	flds	s15, [pc, #-660]
  4e304c:	eef1fa10 	fmstat
  4e3050:	4ef0ca67 	fcpysmi	s25, s15
  4e3054:	eaffff02 	b	4e2c64 <_ZN3Car10stepPhysicEv+0x31c>
  4e3058:	eef17acb 	fsqrts	s15, s22
  4e305c:	eef47a67 	fcmps	s15, s15
  4e3060:	eef1fa10 	fmstat
  4e3064:	1a000064 	bne	4e31fc <_ZN3Car10stepPhysicEv+0x8b4>
  4e3068:	eeb77a00 	fconsts	s14, #112
  4e306c:	eec77a27 	fdivs	s15, s14, s15
  4e3070:	ed1f7aaf 	flds	s14, [pc, #-700]
  4e3074:	ee67daa8 	fmuls	s27, s15, s17
  4e3078:	ee27ea87 	fmuls	s28, s15, s14
  4e307c:	ee27da88 	fmuls	s26, s15, s16
  4e3080:	ee7cca2c 	fadds	s25, s24, s25
  4e3084:	ed1fcab4 	flds	s24, [pc, #-720]
  4e3088:	ee7cca8c 	fadds	s25, s25, s24
  4e308c:	eef4ca4c 	fcmps	s25, s24
  4e3090:	eef1fa10 	fmstat
  4e3094:	0ef0ba69 	fcpyseq	s23, s19
  4e3098:	0eb0ba49 	fcpyseq	s22, s18
  4e309c:	0afffedb 	beq	4e2c10 <_ZN3Car10stepPhysicEv+0x2c8>
  4e30a0:	eef17aec 	fsqrts	s15, s25
  4e30a4:	eef47a67 	fcmps	s15, s15
  4e30a8:	eef1fa10 	fmstat
  4e30ac:	1a000044 	bne	4e31c4 <_ZN3Car10stepPhysicEv+0x87c>
  4e30b0:	eeb77a00 	fconsts	s14, #112
  4e30b4:	eec77a27 	fdivs	s15, s14, s15
  4e30b8:	ed1f7ac1 	flds	s14, [pc, #-772]
  4e30bc:	ee67baa9 	fmuls	s23, s15, s19
  4e30c0:	ee27ca87 	fmuls	s24, s15, s14
  4e30c4:	ee27ba89 	fmuls	s22, s15, s18
  4e30c8:	eafffed0 	b	4e2c10 <_ZN3Car10stepPhysicEv+0x2c8>
  4e30cc:	eeb17ae7 	fsqrts	s14, s15
  4e30d0:	eeb47a47 	fcmps	s14, s14
  4e30d4:	eef1fa10 	fmstat
  4e30d8:	1a000043 	bne	4e31ec <_ZN3Car10stepPhysicEv+0x8a4>
  4e30dc:	eef77a00 	fconsts	s15, #112
  4e30e0:	eec77a87 	fdivs	s15, s15, s14
  4e30e4:	ed9d7a1a 	flds	s14, [sp, #104]
  4e30e8:	ee676a27 	fmuls	s13, s14, s15
  4e30ec:	ed9d7a18 	flds	s14, [sp, #96]
  4e30f0:	edcd6a1a 	fsts	s13, [sp, #104]
  4e30f4:	ee277a27 	fmuls	s14, s14, s15
  4e30f8:	eddd6a19 	flds	s13, [sp, #100]
  4e30fc:	ee667aa7 	fmuls	s15, s13, s15
  4e3100:	ed8d7a18 	fsts	s14, [sp, #96]
  4e3104:	edcd7a19 	fsts	s15, [sp, #100]
  4e3108:	eafffe8d 	b	4e2b44 <_ZN3Car10stepPhysicEv+0x1fc>
  4e310c:	eeb17ae7 	fsqrts	s14, s15
  4e3110:	eeb47a47 	fcmps	s14, s14
  4e3114:	eef1fa10 	fmstat
  4e3118:	1a00001e 	bne	4e3198 <_ZN3Car10stepPhysicEv+0x850>
  4e311c:	eef77a00 	fconsts	s15, #112
  4e3120:	eec77a87 	fdivs	s15, s15, s14
  4e3124:	ee699aa7 	fmuls	s19, s19, s15
  4e3128:	ee299a27 	fmuls	s18, s18, s15
  4e312c:	ee6aaaa7 	fmuls	s21, s21, s15
  4e3130:	ee29caa9 	fmuls	s24, s19, s19
  4e3134:	ee69ca09 	fmuls	s25, s18, s18
  4e3138:	eafffe72 	b	4e2b08 <_ZN3Car10stepPhysicEv+0x1c0>
  4e313c:	eef17ac7 	fsqrts	s15, s14
  4e3140:	eef47a67 	fcmps	s15, s15
  4e3144:	eef1fa10 	fmstat
  4e3148:	1a000007 	bne	4e316c <_ZN3Car10stepPhysicEv+0x824>
  4e314c:	eeb77a00 	fconsts	s14, #112
  4e3150:	eec77a27 	fdivs	s15, s14, s15
  4e3154:	ee688aa7 	fmuls	s17, s17, s15
  4e3158:	ee288a27 	fmuls	s16, s16, s15
  4e315c:	ee2aaa27 	fmuls	s20, s20, s15
  4e3160:	ee28baa8 	fmuls	s22, s17, s17
  4e3164:	ee68ba08 	fmuls	s23, s16, s16
  4e3168:	eafffe5f 	b	4e2aec <_ZN3Car10stepPhysicEv+0x1a4>
  4e316c:	ee170a10 	fmrs	r0, s14
  4e3170:	ebfa35ac 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e3174:	eeb77a00 	fconsts	s14, #112
  4e3178:	ee070a90 	fmsr	s15, r0
  4e317c:	eec77a27 	fdivs	s15, s14, s15
  4e3180:	ee688aa7 	fmuls	s17, s17, s15
  4e3184:	ee288a27 	fmuls	s16, s16, s15
  4e3188:	ee2aaa27 	fmuls	s20, s20, s15
  4e318c:	ee28baa8 	fmuls	s22, s17, s17
  4e3190:	ee68ba08 	fmuls	s23, s16, s16
  4e3194:	eafffe54 	b	4e2aec <_ZN3Car10stepPhysicEv+0x1a4>
  4e3198:	ee170a90 	fmrs	r0, s15
  4e319c:	ebfa35a1 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e31a0:	eef77a00 	fconsts	s15, #112
  4e31a4:	ee070a10 	fmsr	s14, r0
  4e31a8:	eec77a87 	fdivs	s15, s15, s14
  4e31ac:	ee699aa7 	fmuls	s19, s19, s15
  4e31b0:	ee299a27 	fmuls	s18, s18, s15
  4e31b4:	ee6aaaa7 	fmuls	s21, s21, s15
  4e31b8:	ee29caa9 	fmuls	s24, s19, s19
  4e31bc:	ee69ca09 	fmuls	s25, s18, s18
  4e31c0:	eafffe50 	b	4e2b08 <_ZN3Car10stepPhysicEv+0x1c0>
  4e31c4:	ee1c0a90 	fmrs	r0, s25
  4e31c8:	ebfa3596 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e31cc:	eeb77a00 	fconsts	s14, #112
  4e31d0:	ee070a90 	fmsr	s15, r0
  4e31d4:	eec77a27 	fdivs	s15, s14, s15
  4e31d8:	ed9f7a66 	flds	s14, [pc, #408]
  4e31dc:	ee67baa9 	fmuls	s23, s15, s19
  4e31e0:	ee27ca87 	fmuls	s24, s15, s14
  4e31e4:	ee27ba89 	fmuls	s22, s15, s18
  4e31e8:	eafffe88 	b	4e2c10 <_ZN3Car10stepPhysicEv+0x2c8>
  4e31ec:	ee170a90 	fmrs	r0, s15
  4e31f0:	ebfa358c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e31f4:	ee070a10 	fmsr	s14, r0
  4e31f8:	eaffffb7 	b	4e30dc <_ZN3Car10stepPhysicEv+0x794>
  4e31fc:	ee1b0a10 	fmrs	r0, s22
  4e3200:	ebfa3588 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4e3204:	eeb77a00 	fconsts	s14, #112
  4e3208:	ee070a90 	fmsr	s15, r0
  4e320c:	eec77a27 	fdivs	s15, s14, s15
  4e3210:	ed9f7a58 	flds	s14, [pc, #352]
  4e3214:	ee67daa8 	fmuls	s27, s15, s17
  4e3218:	ee27ea87 	fmuls	s28, s15, s14
  4e321c:	ee27da88 	fmuls	s26, s15, s16
  4e3220:	eaffff96 	b	4e3080 <_ZN3Car10stepPhysicEv+0x738>
  4e3224:	e2842d17 	add	r2, r4, #1472	; 0x5c0
  4e3228:	eddd6a1c 	flds	s13, [sp, #112]
  4e322c:	edd27a00 	flds	s15, [r2]
  4e3230:	ee766ae7 	fsubs	s13, s13, s15
  4e3234:	e2843e5b 	add	r3, r4, #1456	; 0x5b0
  4e3238:	e3a02001 	mov	r2, #1	; 0x1
  4e323c:	e283300c 	add	r3, r3, #12	; 0xc
  4e3240:	ed937a00 	flds	s14, [r3]
  4e3244:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4e3248:	e2833004 	add	r3, r3, #4	; 0x4
  4e324c:	edd37a00 	flds	s15, [r3]
  4e3250:	ee668aa6 	fmuls	s17, s13, s13
  4e3254:	eddd6a1b 	flds	s13, [sp, #108]
  4e3258:	ee367ac7 	fsubs	s14, s13, s14
  4e325c:	ee478a07 	fmacs	s17, s14, s14
  4e3260:	ed9d7a1d 	flds	s14, [sp, #116]
  4e3264:	ee777a67 	fsubs	s15, s14, s15
  4e3268:	ee478aa7 	fmacs	s17, s15, s15
  4e326c:	eef18ae8 	fsqrts	s17, s17
  4e3270:	ee181a90 	fmrs	r1, s17
  4e3274:	ebff48ab 	bl	4b5528 <_ZN6Player20addDistanceTravelledEfi>
  4e3278:	ed947a40 	flds	s14, [r4, #256]
  4e327c:	eddf7a3e 	flds	s15, [pc, #248]
  4e3280:	eeb47ae7 	fcmpes	s14, s15
  4e3284:	eef1fa10 	fmstat
  4e3288:	da000002 	ble	4e3298 <_ZN3Car10stepPhysicEv+0x950>
  4e328c:	e5960000 	ldr	r0, [r6]
  4e3290:	ee181a90 	fmrs	r1, s17
  4e3294:	ebff48f0 	bl	4b565c <_ZN6Player23addCurrentDriftDistanceEf>
  4e3298:	e5d435c9 	ldrb	r3, [r4, #1481]
  4e329c:	e3530000 	cmp	r3, #0	; 0x0
  4e32a0:	0afffef1 	beq	4e2e6c <_ZN3Car10stepPhysicEv+0x524>
  4e32a4:	e1a01005 	mov	r1, r5
  4e32a8:	e594002c 	ldr	r0, [r4, #44]
  4e32ac:	ed9d8a1d 	flds	s16, [sp, #116]
  4e32b0:	ebfbd087 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4e32b4:	ee060a90 	fmsr	s13, r0
  4e32b8:	eeb48a66 	fcmps	s16, s13
  4e32bc:	eef1fa10 	fmstat
  4e32c0:	dafffee9 	ble	4e2e6c <_ZN3Car10stepPhysicEv+0x524>
  4e32c4:	e79a3007 	ldr	r3, [sl, r7]
  4e32c8:	ee181a90 	fmrs	r1, s17
  4e32cc:	e5930000 	ldr	r0, [r3]
  4e32d0:	ebff496b 	bl	4b5884 <_ZN6Player22addCurrentJumpDistanceEf>
  4e32d4:	eafffee4 	b	4e2e6c <_ZN3Car10stepPhysicEv+0x524>
  4e32d8:	e59f00a0 	ldr	r0, [pc, #160]	; 4e3380 <_ZN3Car10stepPhysicEv+0xa38>
  4e32dc:	e3a010a6 	mov	r1, #166	; 0xa6
  4e32e0:	e59f209c 	ldr	r2, [pc, #156]	; 4e3384 <_ZN3Car10stepPhysicEv+0xa3c>
  4e32e4:	e59f309c 	ldr	r3, [pc, #156]	; 4e3388 <_ZN3Car10stepPhysicEv+0xa40>
  4e32e8:	e08f0000 	add	r0, pc, r0
  4e32ec:	e08f2002 	add	r2, pc, r2
  4e32f0:	e08f3003 	add	r3, pc, r3
  4e32f4:	ebfa3821 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e32f8:	e5943024 	ldr	r3, [r4, #36]
  4e32fc:	eafffd9e 	b	4e297c <_ZN3Car10stepPhysicEv+0x34>
  4e3300:	e59f0084 	ldr	r0, [pc, #132]	; 4e338c <_ZN3Car10stepPhysicEv+0xa44>
  4e3304:	e3a010a6 	mov	r1, #166	; 0xa6
  4e3308:	e59f2080 	ldr	r2, [pc, #128]	; 4e3390 <_ZN3Car10stepPhysicEv+0xa48>
  4e330c:	e59f3080 	ldr	r3, [pc, #128]	; 4e3394 <_ZN3Car10stepPhysicEv+0xa4c>
  4e3310:	e08f0000 	add	r0, pc, r0
  4e3314:	e08f2002 	add	r2, pc, r2
  4e3318:	e08f3003 	add	r3, pc, r3
  4e331c:	ebfa3817 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e3320:	e5945024 	ldr	r5, [r4, #36]
  4e3324:	eafffea9 	b	4e2dd0 <_ZN3Car10stepPhysicEv+0x488>
  4e3328:	e59f0068 	ldr	r0, [pc, #104]	; 4e3398 <_ZN3Car10stepPhysicEv+0xa50>
  4e332c:	e3a010a6 	mov	r1, #166	; 0xa6
  4e3330:	e59f2064 	ldr	r2, [pc, #100]	; 4e339c <_ZN3Car10stepPhysicEv+0xa54>
  4e3334:	e59f3064 	ldr	r3, [pc, #100]	; 4e33a0 <_ZN3Car10stepPhysicEv+0xa58>
  4e3338:	e08f0000 	add	r0, pc, r0
  4e333c:	e08f2002 	add	r2, pc, r2
  4e3340:	e08f3003 	add	r3, pc, r3
  4e3344:	ebfa380d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e3348:	e5943024 	ldr	r3, [r4, #36]
  4e334c:	eafffeb1 	b	4e2e18 <_ZN3Car10stepPhysicEv+0x4d0>
  4e3350:	e59f004c 	ldr	r0, [pc, #76]	; 4e33a4 <_ZN3Car10stepPhysicEv+0xa5c>
  4e3354:	e3a010a6 	mov	r1, #166	; 0xa6
  4e3358:	e59f2048 	ldr	r2, [pc, #72]	; 4e33a8 <_ZN3Car10stepPhysicEv+0xa60>
  4e335c:	e59f3048 	ldr	r3, [pc, #72]	; 4e33ac <_ZN3Car10stepPhysicEv+0xa64>
  4e3360:	e08f0000 	add	r0, pc, r0
  4e3364:	e08f2002 	add	r2, pc, r2
  4e3368:	e08f3003 	add	r3, pc, r3
  4e336c:	ebfa3803 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e3370:	e5940024 	ldr	r0, [r4, #36]
  4e3374:	eafffeb0 	b	4e2e3c <_ZN3Car10stepPhysicEv+0x4f4>
  4e3378:	00000000 	.word	0x00000000
  4e337c:	3f19999a 	.word	0x3f19999a
  4e3380:	00846aac 	.word	0x00846aac
  4e3384:	00861794 	.word	0x00861794
  4e3388:	00846ae0 	.word	0x00846ae0
  4e338c:	00846a84 	.word	0x00846a84
  4e3390:	0086176c 	.word	0x0086176c
  4e3394:	00846ab8 	.word	0x00846ab8
  4e3398:	00846a5c 	.word	0x00846a5c
  4e339c:	00861744 	.word	0x00861744
  4e33a0:	00846a90 	.word	0x00846a90
  4e33a4:	00846a34 	.word	0x00846a34
  4e33a8:	0086171c 	.word	0x0086171c
  4e33ac:	00846a68 	.word	0x00846a68
