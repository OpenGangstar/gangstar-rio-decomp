/* _ZN8Airplane4stepEv
 * Airplane::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32586
 * Address: 0x004d3e48  Size: 0x340
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 32586
 * Status: analysis listing
 */

004d3e48 <_ZN8Airplane4stepEv>:
  4d3e48:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d3e4c:	ed2d8b02 	vstmdb	sp!, {d8}
  4d3e50:	e24dd090 	sub	sp, sp, #144	; 0x90
  4d3e54:	e1a04000 	mov	r4, r0
  4d3e58:	ebfbe0e5 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4d3e5c:	e3500000 	cmp	r0, #0	; 0x0
  4d3e60:	1a000002 	bne	4d3e70 <_ZN8Airplane4stepEv+0x28>
  4d3e64:	e28dd090 	add	sp, sp, #144	; 0x90
  4d3e68:	ecbd8b02 	vldmia	sp!, {d8}
  4d3e6c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4d3e70:	e5943518 	ldr	r3, [r4, #1304]
  4d3e74:	edd47a51 	flds	s15, [r4, #324]
  4d3e78:	e1a00004 	mov	r0, r4
  4d3e7c:	edc47a4e 	fsts	s15, [r4, #312]
  4d3e80:	e3c3300f 	bic	r3, r3, #15	; 0xf
  4d3e84:	edd47a52 	flds	s15, [r4, #328]
  4d3e88:	e5843518 	str	r3, [r4, #1304]
  4d3e8c:	edc47a4f 	fsts	s15, [r4, #316]
  4d3e90:	edd47a53 	flds	s15, [r4, #332]
  4d3e94:	edc47a50 	fsts	s15, [r4, #320]
  4d3e98:	eb0006a8 	bl	4d5940 <_ZN8Airplane17_updateWaterSoundEv>
  4d3e9c:	e5943184 	ldr	r3, [r4, #388]
  4d3ea0:	eddf7ab5 	flds	s15, [pc, #724]
  4d3ea4:	edd36a15 	flds	s13, [r3, #84]
  4d3ea8:	ed937a16 	flds	s14, [r3, #88]
  4d3eac:	edc46a51 	fsts	s13, [r4, #324]
  4d3eb0:	ed847a52 	fsts	s14, [r4, #328]
  4d3eb4:	ed937a14 	flds	s14, [r3, #80]
  4d3eb8:	ee677a27 	fmuls	s15, s14, s15
  4d3ebc:	ed9f7aaf 	flds	s14, [pc, #700]
  4d3ec0:	e1a00004 	mov	r0, r4
  4d3ec4:	ee676a87 	fmuls	s13, s15, s14
  4d3ec8:	edc47ab4 	fsts	s15, [r4, #720]
  4d3ecc:	ee161a90 	fmrs	r1, s13
  4d3ed0:	eb0540fa 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4d3ed4:	e59422e0 	ldr	r2, [r4, #736]
  4d3ed8:	e28d0084 	add	r0, sp, #132	; 0x84
  4d3edc:	e2823050 	add	r3, r2, #80	; 0x50
  4d3ee0:	e28210f0 	add	r1, r2, #240	; 0xf0
  4d3ee4:	edd36a03 	flds	s13, [r3, #12]
  4d3ee8:	edcd6a21 	fsts	s13, [sp, #132]
  4d3eec:	ed937a04 	flds	s14, [r3, #16]
  4d3ef0:	ed8d7a22 	fsts	s14, [sp, #136]
  4d3ef4:	edd37a05 	flds	s15, [r3, #20]
  4d3ef8:	edcd7a23 	fsts	s15, [sp, #140]
  4d3efc:	ed916a03 	flds	s12, [r1, #12]
  4d3f00:	ee766ac6 	fsubs	s13, s13, s12
  4d3f04:	edcd6a21 	fsts	s13, [sp, #132]
  4d3f08:	edd16a04 	flds	s13, [r1, #16]
  4d3f0c:	ee377a66 	fsubs	s14, s14, s13
  4d3f10:	ed8d7a22 	fsts	s14, [sp, #136]
  4d3f14:	ed917a05 	flds	s14, [r1, #20]
  4d3f18:	ee777ac7 	fsubs	s15, s15, s14
  4d3f1c:	edcd7a23 	fsts	s15, [sp, #140]
  4d3f20:	edd36a03 	flds	s13, [r3, #12]
  4d3f24:	edcd6a1e 	fsts	s13, [sp, #120]
  4d3f28:	ed937a04 	flds	s14, [r3, #16]
  4d3f2c:	ed8d7a1f 	fsts	s14, [sp, #124]
  4d3f30:	edd37a05 	flds	s15, [r3, #20]
  4d3f34:	edcd7a20 	fsts	s15, [sp, #128]
  4d3f38:	ed926a03 	flds	s12, [r2, #12]
  4d3f3c:	ee766ac6 	fsubs	s13, s13, s12
  4d3f40:	edcd6a1e 	fsts	s13, [sp, #120]
  4d3f44:	edd26a04 	flds	s13, [r2, #16]
  4d3f48:	ee377a66 	fsubs	s14, s14, s13
  4d3f4c:	ed8d7a1f 	fsts	s14, [sp, #124]
  4d3f50:	ed927a05 	flds	s14, [r2, #20]
  4d3f54:	ee777ac7 	fsubs	s15, s15, s14
  4d3f58:	edcd7a20 	fsts	s15, [sp, #128]
  4d3f5c:	ebfc821d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d3f60:	e28d0078 	add	r0, sp, #120	; 0x78
  4d3f64:	ebfc821b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d3f68:	ed9d6a23 	flds	s12, [sp, #140]
  4d3f6c:	eddd5a1f 	flds	s11, [sp, #124]
  4d3f70:	eddd4a20 	flds	s9, [sp, #128]
  4d3f74:	eddd3a22 	flds	s7, [sp, #136]
  4d3f78:	ed9d5a21 	flds	s10, [sp, #132]
  4d3f7c:	ed9d4a1e 	flds	s8, [sp, #120]
  4d3f80:	ee647aa3 	fmuls	s15, s9, s7
  4d3f84:	e28d006c 	add	r0, sp, #108	; 0x6c
  4d3f88:	ee267a04 	fmuls	s14, s12, s8
  4d3f8c:	ee656a85 	fmuls	s13, s11, s10
  4d3f90:	ee557a86 	fmscs	s15, s11, s12
  4d3f94:	ee536a84 	fmscs	s13, s7, s8
  4d3f98:	edcd7a1b 	fsts	s15, [sp, #108]
  4d3f9c:	ee147a85 	fmscs	s14, s9, s10
  4d3fa0:	edcd6a1d 	fsts	s13, [sp, #116]
  4d3fa4:	ed8d7a1c 	fsts	s14, [sp, #112]
  4d3fa8:	ebfc820a 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d3fac:	e28d0060 	add	r0, sp, #96	; 0x60
  4d3fb0:	e1a01004 	mov	r1, r4
  4d3fb4:	e5943000 	ldr	r3, [r4]
  4d3fb8:	e1a0e00f 	mov	lr, pc
  4d3fbc:	e593f06c 	ldr	pc, [r3, #108]
  4d3fc0:	ed947a67 	flds	s14, [r4, #412]
  4d3fc4:	e59430e0 	ldr	r3, [r4, #224]
  4d3fc8:	eddd7a18 	flds	s15, [sp, #96]
  4d3fcc:	edcd7a15 	fsts	s15, [sp, #84]
  4d3fd0:	eddd7a19 	flds	s15, [sp, #100]
  4d3fd4:	edcd7a16 	fsts	s15, [sp, #88]
  4d3fd8:	eef07a08 	fconsts	s15, #8
  4d3fdc:	e1a00003 	mov	r0, r3
  4d3fe0:	e28d1054 	add	r1, sp, #84	; 0x54
  4d3fe4:	ee777a27 	fadds	s15, s14, s15
  4d3fe8:	edcd7a17 	fsts	s15, [sp, #92]
  4d3fec:	e5933000 	ldr	r3, [r3]
  4d3ff0:	e1a0e00f 	mov	lr, pc
  4d3ff4:	e593f0a8 	ldr	pc, [r3, #168]
  4d3ff8:	e594302c 	ldr	r3, [r4, #44]
  4d3ffc:	eddf7a60 	flds	s15, [pc, #384]
  4d4000:	e5932094 	ldr	r2, [r3, #148]
  4d4004:	ed927a0b 	flds	s14, [r2, #44]
  4d4008:	ee277a27 	fmuls	s14, s14, s15
  4d400c:	edd26a0a 	flds	s13, [r2, #40]
  4d4010:	ed926a0c 	flds	s12, [r2, #48]
  4d4014:	edcd7a08 	fsts	s15, [sp, #32]
  4d4018:	edcd7a09 	fsts	s15, [sp, #36]
  4d401c:	edcd7a0a 	fsts	s15, [sp, #40]
  4d4020:	edcd7a04 	fsts	s15, [sp, #16]
  4d4024:	edcd7a05 	fsts	s15, [sp, #20]
  4d4028:	edcd7a06 	fsts	s15, [sp, #24]
  4d402c:	ee067aa7 	fmacs	s14, s13, s15
  4d4030:	eeff6a00 	fconsts	s13, #240
  4d4034:	ee366a07 	fadds	s12, s12, s14
  4d4038:	eeb77a00 	fconsts	s14, #112
  4d403c:	eeb46ae6 	fcmpes	s12, s13
  4d4040:	ed8d7a0b 	fsts	s14, [sp, #44]
  4d4044:	ed8d7a07 	fsts	s14, [sp, #28]
  4d4048:	eef1fa10 	fmstat
  4d404c:	9a000040 	bls	4d4154 <_ZN8Airplane4stepEv+0x30c>
  4d4050:	edcd7a10 	fsts	s15, [sp, #64]
  4d4054:	ed8d7a11 	fsts	s14, [sp, #68]
  4d4058:	edcd7a0f 	fsts	s15, [sp, #60]
  4d405c:	e5932094 	ldr	r2, [r3, #148]
  4d4060:	e28d7010 	add	r7, sp, #16	; 0x10
  4d4064:	e28d103c 	add	r1, sp, #60	; 0x3c
  4d4068:	e1a00007 	mov	r0, r7
  4d406c:	e2822028 	add	r2, r2, #40	; 0x28
  4d4070:	ebfad4b5 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4d4074:	ed947ab4 	flds	s14, [r4, #720]
  4d4078:	eddf7a40 	flds	s15, [pc, #256]
  4d407c:	ee676a27 	fmuls	s13, s14, s15
  4d4080:	e28d8020 	add	r8, sp, #32	; 0x20
  4d4084:	e28d2030 	add	r2, sp, #48	; 0x30
  4d4088:	e1a00008 	mov	r0, r8
  4d408c:	ed9f8a3c 	flds	s16, [pc, #240]
  4d4090:	ed8d8a0c 	fsts	s16, [sp, #48]
  4d4094:	ed8d8a0d 	fsts	s16, [sp, #52]
  4d4098:	e1a0500d 	mov	r5, sp
  4d409c:	eef77a00 	fconsts	s15, #112
  4d40a0:	ee161a90 	fmrs	r1, s13
  4d40a4:	edcd7a0e 	fsts	s15, [sp, #56]
  4d40a8:	ebff3cf1 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4d40ac:	e59460e0 	ldr	r6, [r4, #224]
  4d40b0:	e1a01007 	mov	r1, r7
  4d40b4:	e1a02008 	mov	r2, r8
  4d40b8:	e1a0000d 	mov	r0, sp
  4d40bc:	e5963000 	ldr	r3, [r6]
  4d40c0:	e59370a0 	ldr	r7, [r3, #160]
  4d40c4:	ebff3c12 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4d40c8:	e1a00006 	mov	r0, r6
  4d40cc:	e1a0100d 	mov	r1, sp
  4d40d0:	e12fff37 	blx	r7
  4d40d4:	e59432dc 	ldr	r3, [r4, #732]
  4d40d8:	e3530000 	cmp	r3, #0	; 0x0
  4d40dc:	da000009 	ble	4d4108 <_ZN8Airplane4stepEv+0x2c0>
  4d40e0:	e3a03000 	mov	r3, #0	; 0x0
  4d40e4:	e1a02003 	mov	r2, r3
  4d40e8:	e59412e0 	ldr	r1, [r4, #736]
  4d40ec:	e2822001 	add	r2, r2, #1	; 0x1
  4d40f0:	e0811003 	add	r1, r1, r3
  4d40f4:	ed818a09 	fsts	s16, [r1, #36]
  4d40f8:	e59412dc 	ldr	r1, [r4, #732]
  4d40fc:	e2833050 	add	r3, r3, #80	; 0x50
  4d4100:	e1510002 	cmp	r1, r2
  4d4104:	cafffff7 	bgt	4d40e8 <_ZN8Airplane4stepEv+0x2a0>
  4d4108:	e5943024 	ldr	r3, [r4, #36]
  4d410c:	e3530000 	cmp	r3, #0	; 0x0
  4d4110:	0a000009 	beq	4d413c <_ZN8Airplane4stepEv+0x2f4>
  4d4114:	e594209c 	ldr	r2, [r4, #156]
  4d4118:	e3520000 	cmp	r2, #0	; 0x0
  4d411c:	0a000006 	beq	4d413c <_ZN8Airplane4stepEv+0x2f4>
  4d4120:	e1a00003 	mov	r0, r3
  4d4124:	e5933000 	ldr	r3, [r3]
  4d4128:	e1a0e00f 	mov	lr, pc
  4d412c:	e593f050 	ldr	pc, [r3, #80]
  4d4130:	e1a01000 	mov	r1, r0
  4d4134:	e28400a0 	add	r0, r4, #160	; 0xa0
  4d4138:	ebfc4014 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4d413c:	eddf7a10 	flds	s15, [pc, #64]
  4d4140:	ee173a90 	fmrs	r3, s15
  4d4144:	e584352c 	str	r3, [r4, #1324]
  4d4148:	e5843510 	str	r3, [r4, #1296]
  4d414c:	e5843524 	str	r3, [r4, #1316]
  4d4150:	eaffff43 	b	4d3e64 <_ZN8Airplane4stepEv+0x1c>
  4d4154:	e28d7010 	add	r7, sp, #16	; 0x10
  4d4158:	e3001fdb 	movw	r1, #4059	; 0xfdb
  4d415c:	e34c1049 	movt	r1, #49225	; 0xc049
  4d4160:	e1a00007 	mov	r0, r7
  4d4164:	e28d2048 	add	r2, sp, #72	; 0x48
  4d4168:	edcd7a13 	fsts	s15, [sp, #76]
  4d416c:	ed8d7a14 	fsts	s14, [sp, #80]
  4d4170:	edcd7a12 	fsts	s15, [sp, #72]
  4d4174:	ebff3cbe 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4d4178:	eaffffbd 	b	4d4074 <_ZN8Airplane4stepEv+0x22c>
  4d417c:	42652ee0 	.word	0x42652ee0
  4d4180:	3c8efa35 	.word	0x3c8efa35
  4d4184:	00000000 	.word	0x00000000
