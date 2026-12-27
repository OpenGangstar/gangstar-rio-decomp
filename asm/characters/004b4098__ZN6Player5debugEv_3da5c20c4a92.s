/* _ZN6Player5debugEv
 * Player::debug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28041
 * Address: 0x004b4098  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28041
 * Status: analysis listing
 */

004b4098 <_ZN6Player5debugEv>:
  4b4098:	e92d4070 	push	{r4, r5, r6, lr}
  4b409c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4b40a0:	e24dd0c8 	sub	sp, sp, #200	; 0xc8
  4b40a4:	e1a04000 	mov	r4, r0
  4b40a8:	eb037012 	bl	5900f8 <_ZN9Character5debugEv>
  4b40ac:	e59f324c 	ldr	r3, [pc, #588]	; 4b4300 <_ZN6Player5debugEv+0x268>
  4b40b0:	e79f3003 	ldr	r3, [pc, r3]
  4b40b4:	e5d33000 	ldrb	r3, [r3]
  4b40b8:	e3530000 	cmp	r3, #0	; 0x0
  4b40bc:	0a00005c 	beq	4b4234 <_ZN6Player5debugEv+0x19c>
  4b40c0:	ed9f8a8a 	flds	s16, [pc, #552]
  4b40c4:	e28d00a4 	add	r0, sp, #164	; 0xa4
  4b40c8:	ed8d8a2f 	fsts	s16, [sp, #188]
  4b40cc:	ed8d8a30 	fsts	s16, [sp, #192]
  4b40d0:	ed8d8a31 	fsts	s16, [sp, #196]
  4b40d4:	e1a01004 	mov	r1, r4
  4b40d8:	ed8d8a2c 	fsts	s16, [sp, #176]
  4b40dc:	ed8d8a2d 	fsts	s16, [sp, #180]
  4b40e0:	ed8d8a2e 	fsts	s16, [sp, #184]
  4b40e4:	e5943000 	ldr	r3, [r4]
  4b40e8:	e1a0e00f 	mov	lr, pc
  4b40ec:	e593f06c 	ldr	pc, [r3, #108]
  4b40f0:	eddd7a29 	flds	s15, [sp, #164]
  4b40f4:	ee777a88 	fadds	s15, s15, s16
  4b40f8:	e5943000 	ldr	r3, [r4]
  4b40fc:	ed9d7a2a 	flds	s14, [sp, #168]
  4b4100:	ed9f9a7b 	flds	s18, [pc, #492]
  4b4104:	e28d008c 	add	r0, sp, #140	; 0x8c
  4b4108:	e1a01004 	mov	r1, r4
  4b410c:	eddf8a79 	flds	s17, [pc, #484]
  4b4110:	e28d50bc 	add	r5, sp, #188	; 0xbc
  4b4114:	e28d60b0 	add	r6, sp, #176	; 0xb0
  4b4118:	ee377a08 	fadds	s14, s14, s16
  4b411c:	edcd7a26 	fsts	s15, [sp, #152]
  4b4120:	eddd7a2b 	flds	s15, [sp, #172]
  4b4124:	ee777a89 	fadds	s15, s15, s18
  4b4128:	ed8d7a27 	fsts	s14, [sp, #156]
  4b412c:	edcd7a28 	fsts	s15, [sp, #160]
  4b4130:	e1a0e00f 	mov	lr, pc
  4b4134:	e593f078 	ldr	pc, [r3, #120]
  4b4138:	eeff7a00 	fconsts	s15, #240
  4b413c:	ed9d7a25 	flds	s14, [sp, #148]
  4b4140:	eddd6a23 	flds	s13, [sp, #140]
  4b4144:	e3a0e001 	mov	lr, #1	; 0x1
  4b4148:	e1a00004 	mov	r0, r4
  4b414c:	e1a0300e 	mov	r3, lr
  4b4150:	e28d1098 	add	r1, sp, #152	; 0x98
  4b4154:	e28d2080 	add	r2, sp, #128	; 0x80
  4b4158:	e3a0c000 	mov	ip, #0	; 0x0
  4b415c:	e58de000 	str	lr, [sp]
  4b4160:	e58dc018 	str	ip, [sp, #24]
  4b4164:	e58d6010 	str	r6, [sp, #16]
  4b4168:	e98d5000 	stmib	sp, {ip, lr}
  4b416c:	ee777a27 	fadds	s15, s14, s15
  4b4170:	ed9d7a24 	flds	s14, [sp, #144]
  4b4174:	e58d500c 	str	r5, [sp, #12]
  4b4178:	e58dc014 	str	ip, [sp, #20]
  4b417c:	ee766a88 	fadds	s13, s13, s16
  4b4180:	ee377a08 	fadds	s14, s14, s16
  4b4184:	ee666aa8 	fmuls	s13, s13, s17
  4b4188:	ee277a28 	fmuls	s14, s14, s17
  4b418c:	edcd6a20 	fsts	s13, [sp, #128]
  4b4190:	ee677aa8 	fmuls	s15, s15, s17
  4b4194:	ed8d7a21 	fsts	s14, [sp, #132]
  4b4198:	edcd7a22 	fsts	s15, [sp, #136]
  4b419c:	ebfc620c 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  4b41a0:	e3500000 	cmp	r0, #0	; 0x0
  4b41a4:	1a000025 	bne	4b4240 <_ZN6Player5debugEv+0x1a8>
  4b41a8:	e1a01004 	mov	r1, r4
  4b41ac:	e28d0074 	add	r0, sp, #116	; 0x74
  4b41b0:	e5943000 	ldr	r3, [r4]
  4b41b4:	e1a0e00f 	mov	lr, pc
  4b41b8:	e593f06c 	ldr	pc, [r3, #108]
  4b41bc:	eddd7a1d 	flds	s15, [sp, #116]
  4b41c0:	ee777a88 	fadds	s15, s15, s16
  4b41c4:	ed9d7a1e 	flds	s14, [sp, #120]
  4b41c8:	e28d0068 	add	r0, sp, #104	; 0x68
  4b41cc:	e1a01005 	mov	r1, r5
  4b41d0:	e3e02000 	mvn	r2, #0	; 0x0
  4b41d4:	ee378a08 	fadds	s16, s14, s16
  4b41d8:	edcd7a1a 	fsts	s15, [sp, #104]
  4b41dc:	eddd7a1f 	flds	s15, [sp, #124]
  4b41e0:	ee379a89 	fadds	s18, s15, s18
  4b41e4:	ed8d8a1b 	fsts	s16, [sp, #108]
  4b41e8:	ed8d9a1c 	fsts	s18, [sp, #112]
  4b41ec:	ebfbfc84 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  4b41f0:	eddf6a41 	flds	s13, [pc, #260]
  4b41f4:	eddd5a2c 	flds	s11, [sp, #176]
  4b41f8:	ed9d6a2f 	flds	s12, [sp, #188]
  4b41fc:	ee056aa6 	fmacs	s12, s11, s13
  4b4200:	eddd7a30 	flds	s15, [sp, #192]
  4b4204:	ed9d7a31 	flds	s14, [sp, #196]
  4b4208:	eddd5a2e 	flds	s11, [sp, #184]
  4b420c:	e1a00005 	mov	r0, r5
  4b4210:	e28d105c 	add	r1, sp, #92	; 0x5c
  4b4214:	e3e02000 	mvn	r2, #0	; 0x0
  4b4218:	ee057aa6 	fmacs	s14, s11, s13
  4b421c:	ed8d6a17 	fsts	s12, [sp, #92]
  4b4220:	ed9d6a2d 	flds	s12, [sp, #180]
  4b4224:	ee467a26 	fmacs	s15, s12, s13
  4b4228:	ed8d7a19 	fsts	s14, [sp, #100]
  4b422c:	edcd7a18 	fsts	s15, [sp, #96]
  4b4230:	ebfbfc73 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  4b4234:	e28dd0c8 	add	sp, sp, #200	; 0xc8
  4b4238:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4b423c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b4240:	e28d0050 	add	r0, sp, #80	; 0x50
  4b4244:	e1a01004 	mov	r1, r4
  4b4248:	e5943000 	ldr	r3, [r4]
  4b424c:	e1a0e00f 	mov	lr, pc
  4b4250:	e593f06c 	ldr	pc, [r3, #108]
  4b4254:	eddd7a14 	flds	s15, [sp, #80]
  4b4258:	ee777a88 	fadds	s15, s15, s16
  4b425c:	e5943000 	ldr	r3, [r4]
  4b4260:	ed9d7a15 	flds	s14, [sp, #84]
  4b4264:	e28d0038 	add	r0, sp, #56	; 0x38
  4b4268:	e1a01004 	mov	r1, r4
  4b426c:	ee377a08 	fadds	s14, s14, s16
  4b4270:	edcd7a11 	fsts	s15, [sp, #68]
  4b4274:	eddd7a16 	flds	s15, [sp, #88]
  4b4278:	ee777a89 	fadds	s15, s15, s18
  4b427c:	ed8d7a12 	fsts	s14, [sp, #72]
  4b4280:	edcd7a13 	fsts	s15, [sp, #76]
  4b4284:	e1a0e00f 	mov	lr, pc
  4b4288:	e593f06c 	ldr	pc, [r3, #108]
  4b428c:	eddd7a0f 	flds	s15, [sp, #60]
  4b4290:	eddd9a0e 	flds	s19, [sp, #56]
  4b4294:	ee799a88 	fadds	s19, s19, s16
  4b4298:	e1a01004 	mov	r1, r4
  4b429c:	e28d002c 	add	r0, sp, #44	; 0x2c
  4b42a0:	e5943000 	ldr	r3, [r4]
  4b42a4:	ee378a88 	fadds	s16, s15, s16
  4b42a8:	eddd7a10 	flds	s15, [sp, #64]
  4b42ac:	ee379a89 	fadds	s18, s15, s18
  4b42b0:	e1a0e00f 	mov	lr, pc
  4b42b4:	e593f078 	ldr	pc, [r3, #120]
  4b42b8:	eddd7a0d 	flds	s15, [sp, #52]
  4b42bc:	e28d0044 	add	r0, sp, #68	; 0x44
  4b42c0:	e28d1020 	add	r1, sp, #32	; 0x20
  4b42c4:	e3e02000 	mvn	r2, #0	; 0x0
  4b42c8:	ee079aa8 	fmacs	s18, s15, s17
  4b42cc:	eddd7a0b 	flds	s15, [sp, #44]
  4b42d0:	ee479aa8 	fmacs	s19, s15, s17
  4b42d4:	eddd7a0c 	flds	s15, [sp, #48]
  4b42d8:	ed8d9a0a 	fsts	s18, [sp, #40]
  4b42dc:	ee078aa8 	fmacs	s16, s15, s17
  4b42e0:	edcd9a08 	fsts	s19, [sp, #32]
  4b42e4:	ed8d8a09 	fsts	s16, [sp, #36]
  4b42e8:	ebfbfc45 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  4b42ec:	eaffffd0 	b	4b4234 <_ZN6Player5debugEv+0x19c>
  4b42f0:	00000000 	.word	0x00000000
  4b42f4:	42480000 	.word	0x42480000
  4b42f8:	44fa0000 	.word	0x44fa0000
  4b42fc:	43960000 	.word	0x43960000
  4b4300:	009d43f0 	.word	0x009d43f0
