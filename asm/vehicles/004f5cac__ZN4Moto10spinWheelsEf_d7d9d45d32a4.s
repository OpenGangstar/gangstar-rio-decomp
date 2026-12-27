/* _ZN4Moto10spinWheelsEf
 * Moto::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9411
 * Address: 0x004f5cac  Size: 0x38c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 9411
 * Status: analysis listing
 */

004f5cac <_ZN4Moto10spinWheelsEf>:
  4f5cac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4f5cb0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4f5cb4:	edd04a4f 	flds	s9, [r0, #316]
  4f5cb8:	edd07a52 	flds	s15, [r0, #328]
  4f5cbc:	ee247aa4 	fmuls	s14, s9, s9
  4f5cc0:	ed905a51 	flds	s10, [r0, #324]
  4f5cc4:	edd05a4e 	flds	s11, [r0, #312]
  4f5cc8:	ed906a53 	flds	s12, [r0, #332]
  4f5ccc:	edd06a50 	flds	s13, [r0, #320]
  4f5cd0:	ed904a6b 	flds	s8, [r0, #428]
  4f5cd4:	edd03a6c 	flds	s7, [r0, #432]
  4f5cd8:	e59032e0 	ldr	r3, [r0, #736]
  4f5cdc:	e24dd064 	sub	sp, sp, #100	; 0x64
  4f5ce0:	ed9f8ace 	flds	s16, [pc, #824]
  4f5ce4:	ed8d8a15 	fsts	s16, [sp, #84]
  4f5ce8:	ed8d8a16 	fsts	s16, [sp, #88]
  4f5cec:	ed8d8a17 	fsts	s16, [sp, #92]
  4f5cf0:	e1a04000 	mov	r4, r0
  4f5cf4:	ee081a90 	fmsr	s17, r1
  4f5cf8:	ee677aa7 	fmuls	s15, s15, s15
  4f5cfc:	ee057aa5 	fmacs	s14, s11, s11
  4f5d00:	ee457a05 	fmacs	s15, s10, s10
  4f5d04:	ee067aa6 	fmacs	s14, s13, s13
  4f5d08:	ee467a06 	fmacs	s15, s12, s12
  4f5d0c:	ee377ac7 	fsubs	s14, s15, s14
  4f5d10:	ee747a27 	fadds	s15, s8, s15
  4f5d14:	ee337a87 	fadds	s14, s7, s14
  4f5d18:	edc07a6b 	fsts	s15, [r0, #428]
  4f5d1c:	ed807a6c 	fsts	s14, [r0, #432]
  4f5d20:	e5933050 	ldr	r3, [r3, #80]
  4f5d24:	e1a00003 	mov	r0, r3
  4f5d28:	e5933000 	ldr	r3, [r3]
  4f5d2c:	e1a0e00f 	mov	lr, pc
  4f5d30:	e593f09c 	ldr	pc, [r3, #156]
  4f5d34:	e28d1054 	add	r1, sp, #84	; 0x54
  4f5d38:	ebfeb5e6 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4f5d3c:	eddf7ab8 	flds	s15, [pc, #736]
  4f5d40:	ed9d7a15 	flds	s14, [sp, #84]
  4f5d44:	eddd6a17 	flds	s13, [sp, #92]
  4f5d48:	ee277a27 	fmuls	s14, s14, s15
  4f5d4c:	ed9d6a16 	flds	s12, [sp, #88]
  4f5d50:	e5d43350 	ldrb	r3, [r4, #848]
  4f5d54:	e3530000 	cmp	r3, #0	; 0x0
  4f5d58:	ee666aa7 	fmuls	s13, s13, s15
  4f5d5c:	ed8d7a15 	fsts	s14, [sp, #84]
  4f5d60:	ee667a27 	fmuls	s15, s12, s15
  4f5d64:	edcd6a17 	fsts	s13, [sp, #92]
  4f5d68:	edcd7a16 	fsts	s15, [sp, #88]
  4f5d6c:	0a000069 	beq	4f5f18 <_ZN4Moto10spinWheelsEf+0x26c>
  4f5d70:	ee172a90 	fmrs	r2, s15
  4f5d74:	eddf7aab 	flds	s15, [pc, #684]
  4f5d78:	ee087ae7 	fnmacs	s14, s17, s15
  4f5d7c:	e59402e0 	ldr	r0, [r4, #736]
  4f5d80:	e28d5044 	add	r5, sp, #68	; 0x44
  4f5d84:	ee163a90 	fmrs	r3, s13
  4f5d88:	e5906050 	ldr	r6, [r0, #80]
  4f5d8c:	e1a00005 	mov	r0, r5
  4f5d90:	e596c000 	ldr	ip, [r6]
  4f5d94:	e59c70a0 	ldr	r7, [ip, #160]
  4f5d98:	ee171a10 	fmrs	r1, s14
  4f5d9c:	ebfeb3cb 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4f5da0:	e1a00006 	mov	r0, r6
  4f5da4:	e1a01005 	mov	r1, r5
  4f5da8:	e12fff37 	blx	r7
  4f5dac:	e59452e0 	ldr	r5, [r4, #736]
  4f5db0:	ed9f6a9d 	flds	s12, [pc, #628]
  4f5db4:	edd57a03 	flds	s15, [r5, #12]
  4f5db8:	eec73a86 	fdivs	s7, s15, s12
  4f5dbc:	ed953a04 	flds	s6, [r5, #16]
  4f5dc0:	e5943184 	ldr	r3, [r4, #388]
  4f5dc4:	ed934a11 	flds	s8, [r3, #68]
  4f5dc8:	edd36a17 	flds	s13, [r3, #92]
  4f5dcc:	ed937a16 	flds	s14, [r3, #88]
  4f5dd0:	edd34a12 	flds	s9, [r3, #72]
  4f5dd4:	edd37a15 	flds	s15, [r3, #84]
  4f5dd8:	e59432c4 	ldr	r3, [r4, #708]
  4f5ddc:	ed945a66 	flds	s10, [r4, #408]
  4f5de0:	e2842d1b 	add	r2, r4, #1728	; 0x6c0
  4f5de4:	e3530003 	cmp	r3, #3	; 0x3
  4f5de8:	e2822004 	add	r2, r2, #4	; 0x4
  4f5dec:	edd25a00 	flds	s11, [r2]
  4f5df0:	eddf9a8a 	flds	s19, [pc, #552]
  4f5df4:	ee836a06 	fdivs	s12, s6, s12
  4f5df8:	ee334ac4 	fsubs	s8, s7, s8
  4f5dfc:	ee067a84 	fmacs	s14, s13, s8
  4f5e00:	ee366a64 	fsubs	s12, s12, s9
  4f5e04:	ee467ac6 	fnmacs	s15, s13, s12
  4f5e08:	ee277a07 	fmuls	s14, s14, s14
  4f5e0c:	ee077aa7 	fmacs	s14, s15, s15
  4f5e10:	eeb17ac7 	fsqrts	s14, s14
  4f5e14:	eeff6a00 	fconsts	s13, #240
  4f5e18:	eef77a00 	fconsts	s15, #112
  4f5e1c:	1ef07a66 	fcpysne	s15, s13
  4f5e20:	ee277a87 	fmuls	s14, s15, s14
  4f5e24:	eef37a09 	fconsts	s15, #57
  4f5e28:	eec77a27 	fdivs	s15, s14, s15
  4f5e2c:	ee277aa8 	fmuls	s14, s15, s17
  4f5e30:	eddf7a7e 	flds	s15, [pc, #504]
  4f5e34:	ee877a27 	fdivs	s14, s14, s15
  4f5e38:	eef67a00 	fconsts	s15, #96
  4f5e3c:	ee658a27 	fmuls	s17, s10, s15
  4f5e40:	ee357a87 	fadds	s14, s11, s14
  4f5e44:	ee180a90 	fmrs	r0, s17
  4f5e48:	ee173a10 	fmrs	r3, s14
  4f5e4c:	e58436c4 	str	r3, [r4, #1732]
  4f5e50:	ee279a67 	fnmuls	s18, s14, s15
  4f5e54:	ebf9ecfb 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4f5e58:	ee080a10 	fmsr	s16, r0
  4f5e5c:	ee180a90 	fmrs	r0, s17
  4f5e60:	ebf9ec0b 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4f5e64:	ee687a29 	fmuls	s15, s16, s19
  4f5e68:	ed8d8a0b 	fsts	s16, [sp, #44]
  4f5e6c:	edcd7a0a 	fsts	s15, [sp, #40]
  4f5e70:	edcd7a09 	fsts	s15, [sp, #36]
  4f5e74:	e58d0030 	str	r0, [sp, #48]
  4f5e78:	ee190a10 	fmrs	r0, s18
  4f5e7c:	ebf9ecf1 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4f5e80:	ee080a90 	fmsr	s17, r0
  4f5e84:	ee190a10 	fmrs	r0, s18
  4f5e88:	ebf9ec01 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4f5e8c:	ee288aa9 	fmuls	s16, s17, s19
  4f5e90:	e5d43350 	ldrb	r3, [r4, #848]
  4f5e94:	edcd8a05 	fsts	s17, [sp, #20]
  4f5e98:	e3530000 	cmp	r3, #0	; 0x0
  4f5e9c:	ed8d8a07 	fsts	s16, [sp, #28]
  4f5ea0:	ed8d8a06 	fsts	s16, [sp, #24]
  4f5ea4:	e58d0020 	str	r0, [sp, #32]
  4f5ea8:	1a000049 	bne	4f5fd4 <_ZN4Moto10spinWheelsEf+0x328>
  4f5eac:	edd47a52 	flds	s15, [r4, #328]
  4f5eb0:	ee677aa7 	fmuls	s15, s15, s15
  4f5eb4:	edd46a51 	flds	s13, [r4, #324]
  4f5eb8:	ed947a53 	flds	s14, [r4, #332]
  4f5ebc:	ee467aa6 	fmacs	s15, s13, s13
  4f5ec0:	ee477a07 	fmacs	s15, s14, s14
  4f5ec4:	eef57ac0 	fcmpezs	s15
  4f5ec8:	eef1fa10 	fmstat
  4f5ecc:	ca000047 	bgt	4f5ff0 <_ZN4Moto10spinWheelsEf+0x344>
  4f5ed0:	e59427d0 	ldr	r2, [r4, #2000]
  4f5ed4:	e3520000 	cmp	r2, #0	; 0x0
  4f5ed8:	e59f2154 	ldr	r2, [pc, #340]	; 4f6034 <_ZN4Moto10spinWheelsEf+0x388>
  4f5edc:	c59437dc 	ldrgt	r3, [r4, #2012]
  4f5ee0:	e79f2002 	ldr	r2, [pc, r2]
  4f5ee4:	e5922000 	ldr	r2, [r2]
  4f5ee8:	c5933000 	ldrgt	r3, [r3]
  4f5eec:	e1520003 	cmp	r2, r3
  4f5ef0:	0a00003e 	beq	4f5ff0 <_ZN4Moto10spinWheelsEf+0x344>
  4f5ef4:	e5953000 	ldr	r3, [r5]
  4f5ef8:	e28d1014 	add	r1, sp, #20	; 0x14
  4f5efc:	e1a00003 	mov	r0, r3
  4f5f00:	e5933000 	ldr	r3, [r3]
  4f5f04:	e1a0e00f 	mov	lr, pc
  4f5f08:	e593f0a0 	ldr	pc, [r3, #160]
  4f5f0c:	e28dd064 	add	sp, sp, #100	; 0x64
  4f5f10:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4f5f14:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4f5f18:	e59422e0 	ldr	r2, [r4, #736]
  4f5f1c:	eddf4a42 	flds	s9, [pc, #264]
  4f5f20:	e5943184 	ldr	r3, [r4, #388]
  4f5f24:	edd33a11 	flds	s7, [r3, #68]
  4f5f28:	e2821050 	add	r1, r2, #80	; 0x50
  4f5f2c:	ed916a03 	flds	s12, [r1, #12]
  4f5f30:	ee863a24 	fdivs	s6, s12, s9
  4f5f34:	edd12a04 	flds	s5, [r1, #16]
  4f5f38:	ed935a17 	flds	s10, [r3, #92]
  4f5f3c:	edd35a16 	flds	s11, [r3, #88]
  4f5f40:	ed934a12 	flds	s8, [r3, #72]
  4f5f44:	ed936a15 	flds	s12, [r3, #84]
  4f5f48:	e59432c4 	ldr	r3, [r4, #708]
  4f5f4c:	e28d5034 	add	r5, sp, #52	; 0x34
  4f5f50:	e5926050 	ldr	r6, [r2, #80]
  4f5f54:	e1a00005 	mov	r0, r5
  4f5f58:	e3530003 	cmp	r3, #3	; 0x3
  4f5f5c:	e5963000 	ldr	r3, [r6]
  4f5f60:	e59370a0 	ldr	r7, [r3, #160]
  4f5f64:	eec24aa4 	fdivs	s9, s5, s9
  4f5f68:	ee733a63 	fsubs	s7, s6, s7
  4f5f6c:	ee455a23 	fmacs	s11, s10, s7
  4f5f70:	ee744ac4 	fsubs	s9, s9, s8
  4f5f74:	ee056a64 	fnmacs	s12, s10, s9
  4f5f78:	ee655aa5 	fmuls	s11, s11, s11
  4f5f7c:	ee465a06 	fmacs	s11, s12, s12
  4f5f80:	eef15ae5 	fsqrts	s11, s11
  4f5f84:	eeb75a00 	fconsts	s10, #112
  4f5f88:	eebf6a00 	fconsts	s12, #240
  4f5f8c:	1eb06a45 	fcpysne	s12, s10
  4f5f90:	ee665a25 	fmuls	s11, s12, s11
  4f5f94:	eeb36a09 	fconsts	s12, #57
  4f5f98:	ee856a86 	fdivs	s12, s11, s12
  4f5f9c:	ee665a28 	fmuls	s11, s12, s17
  4f5fa0:	ed9f6a22 	flds	s12, [pc, #136]
  4f5fa4:	ee856a86 	fdivs	s12, s11, s12
  4f5fa8:	ee766a88 	fadds	s13, s13, s16
  4f5fac:	ee366a07 	fadds	s12, s12, s14
  4f5fb0:	ee163a90 	fmrs	r3, s13
  4f5fb4:	ee378a88 	fadds	s16, s15, s16
  4f5fb8:	ee161a10 	fmrs	r1, s12
  4f5fbc:	ee182a10 	fmrs	r2, s16
  4f5fc0:	ebfeb342 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4f5fc4:	e1a00006 	mov	r0, r6
  4f5fc8:	e1a01005 	mov	r1, r5
  4f5fcc:	e12fff37 	blx	r7
  4f5fd0:	eaffff75 	b	4f5dac <_ZN4Moto10spinWheelsEf+0x100>
  4f5fd4:	e5953000 	ldr	r3, [r5]
  4f5fd8:	e28d1024 	add	r1, sp, #36	; 0x24
  4f5fdc:	e1a00003 	mov	r0, r3
  4f5fe0:	e5933000 	ldr	r3, [r3]
  4f5fe4:	e1a0e00f 	mov	lr, pc
  4f5fe8:	e593f0a0 	ldr	pc, [r3, #160]
  4f5fec:	eaffffc6 	b	4f5f0c <_ZN4Moto10spinWheelsEf+0x260>
  4f5ff0:	e5955000 	ldr	r5, [r5]
  4f5ff4:	e28d4004 	add	r4, sp, #4	; 0x4
  4f5ff8:	e1a00004 	mov	r0, r4
  4f5ffc:	e28d1024 	add	r1, sp, #36	; 0x24
  4f6000:	e28d2014 	add	r2, sp, #20	; 0x14
  4f6004:	e5953000 	ldr	r3, [r5]
  4f6008:	e59360a0 	ldr	r6, [r3, #160]
  4f600c:	ebfeb440 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4f6010:	e1a00005 	mov	r0, r5
  4f6014:	e1a01004 	mov	r1, r4
  4f6018:	e12fff36 	blx	r6
  4f601c:	eaffffba 	b	4f5f0c <_ZN4Moto10spinWheelsEf+0x260>
  4f6020:	00000000 	.word	0x00000000
  4f6024:	3c8efa35 	.word	0x3c8efa35
  4f6028:	42480000 	.word	0x42480000
  4f602c:	42c80000 	.word	0x42c80000
  4f6030:	41855555 	.word	0x41855555
  4f6034:	00992d0c 	.word	0x00992d0c
