/* _ZN7Jetpack12UpdatePhysicEf
 * Jetpack::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20999
 * Address: 0x004ee078  Size: 0xea0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 20999
 * Status: analysis listing
 */

004ee078 <_ZN7Jetpack12UpdatePhysicEf>:
  4ee078:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ee07c:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  4ee080:	e5d0391c 	ldrb	r3, [r0, #2332]
  4ee084:	ee091a90 	fmsr	s19, r1
  4ee088:	e59f52bc 	ldr	r5, [pc, #700]	; 4ee34c <_ZN7Jetpack12UpdatePhysicEf+0x2d4>
  4ee08c:	e24dd0bc 	sub	sp, sp, #188	; 0xbc
  4ee090:	e3530000 	cmp	r3, #0	; 0x0
  4ee094:	e1a04000 	mov	r4, r0
  4ee098:	e08f5005 	add	r5, pc, r5
  4ee09c:	e580181c 	str	r1, [r0, #2076]
  4ee0a0:	0a000002 	beq	4ee0b0 <_ZN7Jetpack12UpdatePhysicEf+0x38>
  4ee0a4:	e28dd0bc 	add	sp, sp, #188	; 0xbc
  4ee0a8:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  4ee0ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ee0b0:	e5900024 	ldr	r0, [r0, #36]
  4ee0b4:	e3a01001 	mov	r1, #1	; 0x1
  4ee0b8:	eb06ab10 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4ee0bc:	e5d43793 	ldrb	r3, [r4, #1939]
  4ee0c0:	e59425dc 	ldr	r2, [r4, #1500]
  4ee0c4:	e3530000 	cmp	r3, #0	; 0x0
  4ee0c8:	e59435d8 	ldr	r3, [r4, #1496]
  4ee0cc:	0eb7aa00 	fconstseq	s20, #112
  4ee0d0:	1a00008b 	bne	4ee304 <_ZN7Jetpack12UpdatePhysicEf+0x28c>
  4ee0d4:	e2842e83 	add	r2, r4, #2096	; 0x830
  4ee0d8:	e3a01006 	mov	r1, #6	; 0x6
  4ee0dc:	e282200c 	add	r2, r2, #12	; 0xc
  4ee0e0:	edd27a00 	flds	s15, [r2]
  4ee0e4:	eeb4aa67 	fcmps	s20, s15
  4ee0e8:	ed947a3d 	flds	s14, [r4, #244]
  4ee0ec:	eef1fa10 	fmstat
  4ee0f0:	1e1a3a10 	fmrsne	r3, s20
  4ee0f4:	1584383c 	strne	r3, [r4, #2108]
  4ee0f8:	13a03001 	movne	r3, #1	; 0x1
  4ee0fc:	15c43840 	strbne	r3, [r4, #2112]
  4ee100:	ee6a8a07 	fmuls	s17, s20, s14
  4ee104:	e594302c 	ldr	r3, [r4, #44]
  4ee108:	e5930094 	ldr	r0, [r3, #148]
  4ee10c:	ebfb86e1 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4ee110:	e3500000 	cmp	r0, #0	; 0x0
  4ee114:	1a0002d5 	bne	4eec70 <_ZN7Jetpack12UpdatePhysicEf+0xbf8>
  4ee118:	e594387c 	ldr	r3, [r4, #2172]
  4ee11c:	e3730001 	cmn	r3, #1	; 0x1
  4ee120:	0a000008 	beq	4ee148 <_ZN7Jetpack12UpdatePhysicEf+0xd0>
  4ee124:	eeb7da00 	fconsts	s26, #112
  4ee128:	e2842e83 	add	r2, r4, #2096	; 0x830
  4ee12c:	e282200c 	add	r2, r2, #12	; 0xc
  4ee130:	edd27a00 	flds	s15, [r2]
  4ee134:	e3e03000 	mvn	r3, #0	; 0x0
  4ee138:	e584387c 	str	r3, [r4, #2172]
  4ee13c:	eef47a4d 	fcmps	s15, s26
  4ee140:	eef1fa10 	fmstat
  4ee144:	1a000079 	bne	4ee330 <_ZN7Jetpack12UpdatePhysicEf+0x2b8>
  4ee148:	eeb7da00 	fconsts	s26, #112
  4ee14c:	e59432e0 	ldr	r3, [r4, #736]
  4ee150:	edd37a09 	flds	s15, [r3, #36]
  4ee154:	eef57a40 	fcmpzs	s15
  4ee158:	eddfca94 	flds	s25, [pc, #592]
  4ee15c:	edd36a05 	flds	s13, [r3, #20]
  4ee160:	e59f31e8 	ldr	r3, [pc, #488]	; 4ee350 <_ZN7Jetpack12UpdatePhysicEf+0x2d8>
  4ee164:	eef1fa10 	fmstat
  4ee168:	4ef07a6c 	fcpysmi	s15, s25
  4ee16c:	e7953003 	ldr	r3, [r5, r3]
  4ee170:	ed937a00 	flds	s14, [r3]
  4ee174:	ee767ae7 	fsubs	s15, s13, s15
  4ee178:	eef47ac7 	fcmpes	s15, s14
  4ee17c:	eef1fa10 	fmstat
  4ee180:	ca00005b 	bgt	4ee2f4 <_ZN7Jetpack12UpdatePhysicEf+0x27c>
  4ee184:	e59f31c8 	ldr	r3, [pc, #456]	; 4ee354 <_ZN7Jetpack12UpdatePhysicEf+0x2dc>
  4ee188:	e58d3014 	str	r3, [sp, #20]
  4ee18c:	e7953003 	ldr	r3, [r5, r3]
  4ee190:	edd36a00 	flds	s13, [r3]
  4ee194:	eef47ae6 	fcmpes	s15, s13
  4ee198:	eef1fa10 	fmstat
  4ee19c:	43a08001 	movmi	r8, #1	; 0x1
  4ee1a0:	4ef7ca00 	fconstsmi	s25, #112
  4ee1a4:	4a000007 	bmi	4ee1c8 <_ZN7Jetpack12UpdatePhysicEf+0x150>
  4ee1a8:	ee377a66 	fsubs	s14, s14, s13
  4ee1ac:	eec77a87 	fdivs	s15, s15, s14
  4ee1b0:	eef7ca00 	fconsts	s25, #112
  4ee1b4:	ee7ccae7 	fsubs	s25, s25, s15
  4ee1b8:	eef5cac0 	fcmpezs	s25
  4ee1bc:	eef1fa10 	fmstat
  4ee1c0:	d3a08000 	movle	r8, #0	; 0x0
  4ee1c4:	c3a08001 	movgt	r8, #1	; 0x1
  4ee1c8:	eeb7ea00 	fconsts	s28, #112
  4ee1cc:	e59f2184 	ldr	r2, [pc, #388]	; 4ee358 <_ZN7Jetpack12UpdatePhysicEf+0x2e0>
  4ee1d0:	e59432dc 	ldr	r3, [r4, #732]
  4ee1d4:	e7952002 	ldr	r2, [r5, r2]
  4ee1d8:	edd27a00 	flds	s15, [r2]
  4ee1dc:	e59f2178 	ldr	r2, [pc, #376]	; 4ee35c <_ZN7Jetpack12UpdatePhysicEf+0x2e4>
  4ee1e0:	e3530000 	cmp	r3, #0	; 0x0
  4ee1e4:	e7952002 	ldr	r2, [r5, r2]
  4ee1e8:	ed927a00 	flds	s14, [r2]
  4ee1ec:	ee3eea6c 	fsubs	s28, s28, s25
  4ee1f0:	ee6e7a27 	fmuls	s15, s28, s15
  4ee1f4:	ee4c7a87 	fmacs	s15, s25, s14
  4ee1f8:	ee172a90 	fmrs	r2, s15
  4ee1fc:	e584288c 	str	r2, [r4, #2188]
  4ee200:	da00006b 	ble	4ee3b4 <_ZN7Jetpack12UpdatePhysicEf+0x33c>
  4ee204:	e59fa154 	ldr	sl, [pc, #340]	; 4ee360 <_ZN7Jetpack12UpdatePhysicEf+0x2e8>
  4ee208:	e3a06000 	mov	r6, #0	; 0x0
  4ee20c:	e59f9150 	ldr	r9, [pc, #336]	; 4ee364 <_ZN7Jetpack12UpdatePhysicEf+0x2ec>
  4ee210:	e1a07006 	mov	r7, r6
  4ee214:	e59fb14c 	ldr	fp, [pc, #332]	; 4ee368 <_ZN7Jetpack12UpdatePhysicEf+0x2f0>
  4ee218:	e08fa00a 	add	sl, pc, sl
  4ee21c:	e08f9009 	add	r9, pc, r9
  4ee220:	e08fb00b 	add	fp, pc, fp
  4ee224:	ea000027 	b	4ee2c8 <_ZN7Jetpack12UpdatePhysicEf+0x250>
  4ee228:	e1a00003 	mov	r0, r3
  4ee22c:	e5933000 	ldr	r3, [r3]
  4ee230:	e1a0e00f 	mov	lr, pc
  4ee234:	e593f050 	ldr	pc, [r3, #80]
  4ee238:	e59432e0 	ldr	r3, [r4, #736]
  4ee23c:	e0833006 	add	r3, r3, r6
  4ee240:	ed936a07 	flds	s12, [r3, #28]
  4ee244:	edd36a06 	flds	s13, [r3, #24]
  4ee248:	ed937a08 	flds	s14, [r3, #32]
  4ee24c:	e2866050 	add	r6, r6, #80	; 0x50
  4ee250:	edd07a04 	flds	s15, [r0, #16]
  4ee254:	ee667a27 	fmuls	s15, s12, s15
  4ee258:	edd04a00 	flds	s9, [r0]
  4ee25c:	ed905a08 	flds	s10, [r0, #32]
  4ee260:	edd05a0c 	flds	s11, [r0, #48]
  4ee264:	ee467aa4 	fmacs	s15, s13, s9
  4ee268:	ee477a05 	fmacs	s15, s14, s10
  4ee26c:	ee777aa5 	fadds	s15, s15, s11
  4ee270:	edc37a03 	fsts	s15, [r3, #12]
  4ee274:	edd07a05 	flds	s15, [r0, #20]
  4ee278:	ee667a27 	fmuls	s15, s12, s15
  4ee27c:	edd04a01 	flds	s9, [r0, #4]
  4ee280:	ed905a09 	flds	s10, [r0, #36]
  4ee284:	edd05a0d 	flds	s11, [r0, #52]
  4ee288:	ee467aa4 	fmacs	s15, s13, s9
  4ee28c:	ee477a05 	fmacs	s15, s14, s10
  4ee290:	ee777aa5 	fadds	s15, s15, s11
  4ee294:	edc37a04 	fsts	s15, [r3, #16]
  4ee298:	edd07a06 	flds	s15, [r0, #24]
  4ee29c:	ee667a27 	fmuls	s15, s12, s15
  4ee2a0:	ed905a02 	flds	s10, [r0, #8]
  4ee2a4:	edd05a0a 	flds	s11, [r0, #40]
  4ee2a8:	ed906a0e 	flds	s12, [r0, #56]
  4ee2ac:	ee467a85 	fmacs	s15, s13, s10
  4ee2b0:	ee477a25 	fmacs	s15, s14, s11
  4ee2b4:	ee777a86 	fadds	s15, s15, s12
  4ee2b8:	edc37a05 	fsts	s15, [r3, #20]
  4ee2bc:	e59432dc 	ldr	r3, [r4, #732]
  4ee2c0:	e1530007 	cmp	r3, r7
  4ee2c4:	da00003a 	ble	4ee3b4 <_ZN7Jetpack12UpdatePhysicEf+0x33c>
  4ee2c8:	e5943024 	ldr	r3, [r4, #36]
  4ee2cc:	e2877001 	add	r7, r7, #1	; 0x1
  4ee2d0:	e3530000 	cmp	r3, #0	; 0x0
  4ee2d4:	1affffd3 	bne	4ee228 <_ZN7Jetpack12UpdatePhysicEf+0x1b0>
  4ee2d8:	e1a0300b 	mov	r3, fp
  4ee2dc:	e1a0000a 	mov	r0, sl
  4ee2e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4ee2e4:	e1a02009 	mov	r2, r9
  4ee2e8:	ebfa0c24 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ee2ec:	e5943024 	ldr	r3, [r4, #36]
  4ee2f0:	eaffffcc 	b	4ee228 <_ZN7Jetpack12UpdatePhysicEf+0x1b0>
  4ee2f4:	e59f2058 	ldr	r2, [pc, #88]	; 4ee354 <_ZN7Jetpack12UpdatePhysicEf+0x2dc>
  4ee2f8:	e3a08000 	mov	r8, #0	; 0x0
  4ee2fc:	e58d2014 	str	r2, [sp, #20]
  4ee300:	eaffffb0 	b	4ee1c8 <_ZN7Jetpack12UpdatePhysicEf+0x150>
  4ee304:	ee032a10 	fmsr	s6, r2
  4ee308:	ee033a90 	fmsr	s7, r3
  4ee30c:	eeb87ac3 	fsitos	s14, s6
  4ee310:	eef87ae3 	fsitos	s15, s7
  4ee314:	ee87aa27 	fdivs	s20, s14, s15
  4ee318:	eddf7a09 	flds	s15, [pc, #36]
  4ee31c:	eeb4aae7 	fcmpes	s20, s15
  4ee320:	eef1fa10 	fmstat
  4ee324:	4d9faa07 	fldsmi	s20, [pc, #28]
  4ee328:	5e3aaa0a 	faddspl	s20, s20, s20
  4ee32c:	eaffff68 	b	4ee0d4 <_ZN7Jetpack12UpdatePhysicEf+0x5c>
  4ee330:	ee1d3a10 	fmrs	r3, s26
  4ee334:	e584383c 	str	r3, [r4, #2108]
  4ee338:	e3a03001 	mov	r3, #1	; 0x1
  4ee33c:	e5c43840 	strb	r3, [r4, #2112]
  4ee340:	eaffff81 	b	4ee14c <_ZN7Jetpack12UpdatePhysicEf+0xd4>
  4ee344:	3e19999a 	.word	0x3e19999a
  4ee348:	3e99999a 	.word	0x3e99999a
  4ee34c:	0099740c 	.word	0x0099740c
  4ee350:	00000f58 	.word	0x00000f58
  4ee354:	00002130 	.word	0x00002130
  4ee358:	000033f8 	.word	0x000033f8
  4ee35c:	000012a4 	.word	0x000012a4
  4ee360:	0083bb7c 	.word	0x0083bb7c
  4ee364:	00856864 	.word	0x00856864
  4ee368:	0083bbb0 	.word	0x0083bbb0
  4ee36c:	0000160c 	.word	0x0000160c
  4ee370:	00002a84 	.word	0x00002a84
  4ee374:	000045d4 	.word	0x000045d4
  4ee378:	000047b8 	.word	0x000047b8
  4ee37c:	00000910 	.word	0x00000910
  4ee380:	00002d18 	.word	0x00002d18
  4ee384:	000046bc 	.word	0x000046bc
  4ee388:	000014d8 	.word	0x000014d8
  4ee38c:	00000c34 	.word	0x00000c34
  4ee390:	00004520 	.word	0x00004520
  4ee394:	0000357c 	.word	0x0000357c
  4ee398:	44f52a8f 	.word	0x44f52a8f
  4ee39c:	3d4ccccd 	.word	0x3d4ccccd
  4ee3a0:	3ee66666 	.word	0x3ee66666
  4ee3a4:	c4f52a8f 	.word	0xc4f52a8f
  4ee3a8:	43480000 	.word	0x43480000
  4ee3ac:	43fa0000 	.word	0x43fa0000
  4ee3b0:	00000000 	.word	0x00000000
  4ee3b4:	e5943024 	ldr	r3, [r4, #36]
  4ee3b8:	e3530000 	cmp	r3, #0	; 0x0
  4ee3bc:	0a0002c1 	beq	4eeec8 <_ZN7Jetpack12UpdatePhysicEf+0xe50>
  4ee3c0:	e1a00003 	mov	r0, r3
  4ee3c4:	e5933000 	ldr	r3, [r3]
  4ee3c8:	e1a0e00f 	mov	lr, pc
  4ee3cc:	e593f09c 	ldr	pc, [r3, #156]
  4ee3d0:	eeb79a00 	fconsts	s18, #112
  4ee3d4:	e28dc044 	add	ip, sp, #68	; 0x44
  4ee3d8:	ed1f8a0c 	flds	s16, [pc, #-48]
  4ee3dc:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4ee3e0:	ed8d8a21 	fsts	s16, [sp, #132]
  4ee3e4:	ed8d8a22 	fsts	s16, [sp, #136]
  4ee3e8:	ed8d9a23 	fsts	s18, [sp, #140]
  4ee3ec:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4ee3f0:	e1a0100c 	mov	r1, ip
  4ee3f4:	e28d0090 	add	r0, sp, #144	; 0x90
  4ee3f8:	e28d2084 	add	r2, sp, #132	; 0x84
  4ee3fc:	ebfa6bb1 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4ee400:	ed9d7a25 	flds	s14, [sp, #148]
  4ee404:	eeb17a47 	fnegs	s14, s14
  4ee408:	ee677a08 	fmuls	s15, s14, s16
  4ee40c:	ed8d7a25 	fsts	s14, [sp, #148]
  4ee410:	ed9d7a24 	flds	s14, [sp, #144]
  4ee414:	ee477a08 	fmacs	s15, s14, s16
  4ee418:	ed9d7a26 	flds	s14, [sp, #152]
  4ee41c:	ee777a87 	fadds	s15, s15, s14
  4ee420:	eef47ac9 	fcmpes	s15, s18
  4ee424:	eef1fa10 	fmstat
  4ee428:	cef07a49 	fcpysgt	s15, s18
  4ee42c:	ca000003 	bgt	4ee440 <_ZN7Jetpack12UpdatePhysicEf+0x3c8>
  4ee430:	eebf7a00 	fconsts	s14, #240
  4ee434:	eef47a47 	fcmps	s15, s14
  4ee438:	eef1fa10 	fmstat
  4ee43c:	4ef07a47 	fcpysmi	s15, s14
  4ee440:	eeb73ae7 	fcvtds	d3, s15
  4ee444:	ec510b13 	vmov	r0, r1, d3
  4ee448:	ebfa0ac1 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  4ee44c:	e51f30e8 	ldr	r3, [pc, #-232]	; 4ee36c <_ZN7Jetpack12UpdatePhysicEf+0x2f4>
  4ee450:	e3580000 	cmp	r8, #0	; 0x0
  4ee454:	e7953003 	ldr	r3, [r5, r3]
  4ee458:	ec410b14 	vmov	d4, r0, r1
  4ee45c:	eef7dbc4 	fcvtsd	s27, d4
  4ee460:	ee1d2a90 	fmrs	r2, s27
  4ee464:	e5842890 	str	r2, [r4, #2192]
  4ee468:	edd37a00 	flds	s15, [r3]
  4ee46c:	0a0001cf 	beq	4eebb0 <_ZN7Jetpack12UpdatePhysicEf+0xb38>
  4ee470:	eef4dae7 	fcmpes	s27, s15
  4ee474:	eef1fa10 	fmstat
  4ee478:	5a0001cc 	bpl	4eebb0 <_ZN7Jetpack12UpdatePhysicEf+0xb38>
  4ee47c:	eecd7aa7 	fdivs	s15, s27, s15
  4ee480:	e51f3118 	ldr	r3, [pc, #-280]	; 4ee370 <_ZN7Jetpack12UpdatePhysicEf+0x2f8>
  4ee484:	e7953003 	ldr	r3, [r5, r3]
  4ee488:	edd36a00 	flds	s13, [r3]
  4ee48c:	e59437d0 	ldr	r3, [r4, #2000]
  4ee490:	e3530000 	cmp	r3, #0	; 0x0
  4ee494:	eeb77a00 	fconsts	s14, #112
  4ee498:	ee6c6aa6 	fmuls	s13, s25, s13
  4ee49c:	ee777a67 	fsubs	s15, s14, s15
  4ee4a0:	ee067aa7 	fmacs	s14, s13, s15
  4ee4a4:	da0001c5 	ble	4eebc0 <_ZN7Jetpack12UpdatePhysicEf+0xb48>
  4ee4a8:	e59437dc 	ldr	r3, [r4, #2012]
  4ee4ac:	e5933000 	ldr	r3, [r3]
  4ee4b0:	e3530000 	cmp	r3, #0	; 0x0
  4ee4b4:	0a0001c1 	beq	4eebc0 <_ZN7Jetpack12UpdatePhysicEf+0xb48>
  4ee4b8:	e2843e52 	add	r3, r4, #1312	; 0x520
  4ee4bc:	e2833004 	add	r3, r3, #4	; 0x4
  4ee4c0:	edd37a00 	flds	s15, [r3]
  4ee4c4:	eef57ac0 	fcmpezs	s15
  4ee4c8:	eef1fa10 	fmstat
  4ee4cc:	da0001c3 	ble	4eebe0 <_ZN7Jetpack12UpdatePhysicEf+0xb68>
  4ee4d0:	ee277a27 	fmuls	s14, s14, s15
  4ee4d4:	e51f3168 	ldr	r3, [pc, #-360]	; 4ee374 <_ZN7Jetpack12UpdatePhysicEf+0x2fc>
  4ee4d8:	e7953003 	ldr	r3, [r5, r3]
  4ee4dc:	edd37a00 	flds	s15, [r3]
  4ee4e0:	ee277a27 	fmuls	s14, s14, s15
  4ee4e4:	ed5f7a55 	flds	s15, [pc, #-340]
  4ee4e8:	ee677a27 	fmuls	s15, s14, s15
  4ee4ec:	e51f317c 	ldr	r3, [pc, #-380]	; 4ee378 <_ZN7Jetpack12UpdatePhysicEf+0x300>
  4ee4f0:	ed9d7a26 	flds	s14, [sp, #152]
  4ee4f4:	eddd6a25 	flds	s13, [sp, #148]
  4ee4f8:	edd45a26 	flds	s11, [r4, #152]
  4ee4fc:	e7953003 	ldr	r3, [r5, r3]
  4ee500:	ed936a00 	flds	s12, [r3]
  4ee504:	ee278a87 	fmuls	s16, s15, s14
  4ee508:	ed9d7a24 	flds	s14, [sp, #144]
  4ee50c:	ee676aa6 	fmuls	s13, s15, s13
  4ee510:	ed8d8a26 	fsts	s16, [sp, #152]
  4ee514:	ee277a87 	fmuls	s14, s15, s14
  4ee518:	edcd6a25 	fsts	s13, [sp, #148]
  4ee51c:	ee6a7a06 	fmuls	s15, s20, s12
  4ee520:	ed1f6a63 	flds	s12, [pc, #-396]
  4ee524:	ed8d7a24 	fsts	s14, [sp, #144]
  4ee528:	eef45ac6 	fcmpes	s11, s12
  4ee52c:	ee66bae7 	fnmuls	s23, s13, s15
  4ee530:	eef1fa10 	fmstat
  4ee534:	ee27ca87 	fmuls	s24, s15, s14
  4ee538:	da0001a2 	ble	4eebc8 <_ZN7Jetpack12UpdatePhysicEf+0xb50>
  4ee53c:	e5942184 	ldr	r2, [r4, #388]
  4ee540:	e28d30b0 	add	r3, sp, #176	; 0xb0
  4ee544:	e2822054 	add	r2, r2, #84	; 0x54
  4ee548:	e8920003 	ldm	r2, {r0, r1}
  4ee54c:	e8830003 	stm	r3, {r0, r1}
  4ee550:	ed9d7a2c 	flds	s14, [sp, #176]
  4ee554:	eddd7a2d 	flds	s15, [sp, #180]
  4ee558:	ee279aa7 	fmuls	s18, s15, s15
  4ee55c:	e1a00003 	mov	r0, r3
  4ee560:	ee079a07 	fmacs	s18, s14, s14
  4ee564:	ebfa6d70 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  4ee568:	e1a00004 	mov	r0, r4
  4ee56c:	eef17a08 	fconsts	s15, #24
  4ee570:	ee297a27 	fmuls	s14, s18, s15
  4ee574:	eef07a08 	fconsts	s15, #8
  4ee578:	ee277a27 	fmuls	s14, s14, s15
  4ee57c:	ed5f7a79 	flds	s15, [pc, #-484]
  4ee580:	ee677a27 	fmuls	s15, s14, s15
  4ee584:	ed9d7a2d 	flds	s14, [sp, #180]
  4ee588:	ee67aa87 	fmuls	s21, s15, s14
  4ee58c:	ed9d7a2c 	flds	s14, [sp, #176]
  4ee590:	ee27ba87 	fmuls	s22, s15, s14
  4ee594:	eb04eaf5 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4ee598:	e3500000 	cmp	r0, #0	; 0x0
  4ee59c:	1a00000b 	bne	4ee5d0 <_ZN7Jetpack12UpdatePhysicEf+0x558>
  4ee5a0:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ee5a4:	e2833004 	add	r3, r3, #4	; 0x4
  4ee5a8:	edd37a00 	flds	s15, [r3]
  4ee5ac:	eef57a40 	fcmpzs	s15
  4ee5b0:	eef1fa10 	fmstat
  4ee5b4:	1a000005 	bne	4ee5d0 <_ZN7Jetpack12UpdatePhysicEf+0x558>
  4ee5b8:	e2842d22 	add	r2, r4, #2176	; 0x880
  4ee5bc:	e2822008 	add	r2, r2, #8	; 0x8
  4ee5c0:	edd27a00 	flds	s15, [r2]
  4ee5c4:	eef57a40 	fcmpzs	s15
  4ee5c8:	eef1fa10 	fmstat
  4ee5cc:	0a000224 	beq	4eee64 <_ZN7Jetpack12UpdatePhysicEf+0xdec>
  4ee5d0:	e5940184 	ldr	r0, [r4, #388]
  4ee5d4:	e51f3260 	ldr	r3, [pc, #-608]	; 4ee37c <_ZN7Jetpack12UpdatePhysicEf+0x304>
  4ee5d8:	e28d10a8 	add	r1, sp, #168	; 0xa8
  4ee5dc:	e280200c 	add	r2, r0, #12	; 0xc
  4ee5e0:	e7953003 	ldr	r3, [r5, r3]
  4ee5e4:	edd37a00 	flds	s15, [r3]
  4ee5e8:	ee6e7a27 	fmuls	s15, s28, s15
  4ee5ec:	e51f3274 	ldr	r3, [pc, #-628]	; 4ee380 <_ZN7Jetpack12UpdatePhysicEf+0x308>
  4ee5f0:	e7953003 	ldr	r3, [r5, r3]
  4ee5f4:	ed937a00 	flds	s14, [r3]
  4ee5f8:	ee4c7a87 	fmacs	s15, s25, s14
  4ee5fc:	ee47baea 	fnmacs	s23, s15, s21
  4ee600:	ee07cacb 	fnmacs	s24, s15, s22
  4ee604:	ee2b7a8d 	fmuls	s14, s23, s26
  4ee608:	ee6c7a0d 	fmuls	s15, s24, s26
  4ee60c:	ed8d7a2b 	fsts	s14, [sp, #172]
  4ee610:	edcd7a2a 	fsts	s15, [sp, #168]
  4ee614:	ebfed458 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4ee618:	e5943184 	ldr	r3, [r4, #388]
  4ee61c:	edd37a16 	flds	s15, [r3, #88]
  4ee620:	ee677aa7 	fmuls	s15, s15, s15
  4ee624:	ed937a15 	flds	s14, [r3, #84]
  4ee628:	ee477a07 	fmacs	s15, s14, s14
  4ee62c:	ee287aa8 	fmuls	s14, s17, s17
  4ee630:	eeb47ae7 	fcmpes	s14, s15
  4ee634:	eef1fa10 	fmstat
  4ee638:	4a000171 	bmi	4eec04 <_ZN7Jetpack12UpdatePhysicEf+0xb8c>
  4ee63c:	e59462e0 	ldr	r6, [r4, #736]
  4ee640:	e2843e81 	add	r3, r4, #2064	; 0x810
  4ee644:	e2842c07 	add	r2, r4, #1792	; 0x700
  4ee648:	e594002c 	ldr	r0, [r4, #44]
  4ee64c:	e286800c 	add	r8, r6, #12	; 0xc
  4ee650:	e283300c 	add	r3, r3, #12	; 0xc
  4ee654:	e1a01008 	mov	r1, r8
  4ee658:	edd36a00 	flds	s13, [r3]
  4ee65c:	edd68a05 	flds	s17, [r6, #20]
  4ee660:	e2822004 	add	r2, r2, #4	; 0x4
  4ee664:	ed1f7ab2 	flds	s14, [pc, #-712]
  4ee668:	edd27a00 	flds	s15, [r2]
  4ee66c:	ee269a87 	fmuls	s18, s13, s14
  4ee670:	ed5fbab4 	flds	s23, [pc, #-720]
  4ee674:	ee788ae7 	fsubs	s17, s17, s15
  4ee678:	ebfba395 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4ee67c:	edd67a09 	flds	s15, [r6, #36]
  4ee680:	eeb3ba0e 	fconsts	s22, #62
  4ee684:	ee0a0a90 	fmsr	s21, r0
  4ee688:	eef4aa67 	fcmps	s21, s15
  4ee68c:	eef1fa10 	fmstat
  4ee690:	cef07a6a 	fcpysgt	s15, s21
  4ee694:	ee37ba8b 	fadds	s22, s15, s22
  4ee698:	ee787acb 	fsubs	s15, s17, s22
  4ee69c:	eef07ae7 	fabss	s15, s15
  4ee6a0:	eef47aeb 	fcmpes	s15, s23
  4ee6a4:	eef1fa10 	fmstat
  4ee6a8:	5a000130 	bpl	4eeb70 <_ZN7Jetpack12UpdatePhysicEf+0xaf8>
  4ee6ac:	e2843d22 	add	r3, r4, #2176	; 0x880
  4ee6b0:	e2833008 	add	r3, r3, #8	; 0x8
  4ee6b4:	edd37a00 	flds	s15, [r3]
  4ee6b8:	eef57a40 	fcmpzs	s15
  4ee6bc:	eef1fa10 	fmstat
  4ee6c0:	1a00012a 	bne	4eeb70 <_ZN7Jetpack12UpdatePhysicEf+0xaf8>
  4ee6c4:	ee7ddaad 	fadds	s27, s27, s27
  4ee6c8:	ee3bba68 	fsubs	s22, s22, s17
  4ee6cc:	eeb73aed 	fcvtds	d3, s27
  4ee6d0:	ec510b13 	vmov	r0, r1, d3
  4ee6d4:	ebfa085c 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4ee6d8:	ee8b7a2b 	fdivs	s14, s22, s23
  4ee6dc:	e2842e81 	add	r2, r4, #2064	; 0x810
  4ee6e0:	e282200c 	add	r2, r2, #12	; 0xc
  4ee6e4:	ed926a00 	flds	s12, [r2]
  4ee6e8:	ec410b13 	vmov	d3, r0, r1
  4ee6ec:	eef77a00 	fconsts	s15, #112
  4ee6f0:	ee777a27 	fadds	s15, s14, s15
  4ee6f4:	ee696a67 	fnmuls	s13, s18, s15
  4ee6f8:	ed5f7ad5 	flds	s15, [pc, #-852]
  4ee6fc:	ee266a27 	fmuls	s12, s12, s15
  4ee700:	eef77bc3 	fcvtsd	s15, d3
  4ee704:	ee367a89 	fadds	s14, s13, s18
  4ee708:	ee266a27 	fmuls	s12, s12, s15
  4ee70c:	eef67a00 	fconsts	s15, #96
  4ee710:	eef05ac7 	fabss	s11, s14
  4ee714:	ee657aa7 	fmuls	s15, s11, s15
  4ee718:	eeb46ae7 	fcmpes	s12, s15
  4ee71c:	eef1fa10 	fmstat
  4ee720:	ceb06a67 	fcpysgt	s12, s15
  4ee724:	ca000003 	bgt	4ee738 <_ZN7Jetpack12UpdatePhysicEf+0x6c0>
  4ee728:	eeb56a40 	fcmpzs	s12
  4ee72c:	ed5f7ae1 	flds	s15, [pc, #-900]
  4ee730:	eef1fa10 	fmstat
  4ee734:	4eb06a67 	fcpysmi	s12, s15
  4ee738:	edd67a0c 	flds	s15, [r6, #48]
  4ee73c:	eef47ac6 	fcmpes	s15, s12
  4ee740:	eef1fa10 	fmstat
  4ee744:	ce766ac6 	fsubsgt	s13, s13, s12
  4ee748:	ce367a89 	faddsgt	s14, s13, s18
  4ee74c:	da0001be 	ble	4eee4c <_ZN7Jetpack12UpdatePhysicEf+0xdd4>
  4ee750:	eef57ac0 	fcmpezs	s15
  4ee754:	eef1fa10 	fmstat
  4ee758:	5a00010a 	bpl	4eeb88 <_ZN7Jetpack12UpdatePhysicEf+0xb10>
  4ee75c:	e51f73e0 	ldr	r7, [pc, #-992]	; 4ee384 <_ZN7Jetpack12UpdatePhysicEf+0x30c>
  4ee760:	e51fa3e0 	ldr	sl, [pc, #-992]	; 4ee388 <_ZN7Jetpack12UpdatePhysicEf+0x310>
  4ee764:	e7953007 	ldr	r3, [r5, r7]
  4ee768:	edd36a00 	flds	s13, [r3]
  4ee76c:	ee366ae7 	fsubs	s12, s13, s15
  4ee770:	e51f33ec 	ldr	r3, [pc, #-1004]	; 4ee38c <_ZN7Jetpack12UpdatePhysicEf+0x314>
  4ee774:	e7953003 	ldr	r3, [r5, r3]
  4ee778:	edd35a00 	flds	s11, [r3]
  4ee77c:	eec66a26 	fdivs	s13, s12, s13
  4ee780:	e2842e52 	add	r2, r4, #1312	; 0x520
  4ee784:	e7953007 	ldr	r3, [r5, r7]
  4ee788:	e2822004 	add	r2, r2, #4	; 0x4
  4ee78c:	ed926a00 	flds	s12, [r2]
  4ee790:	eeb56ac0 	fcmpezs	s12
  4ee794:	e795200a 	ldr	r2, [r5, sl]
  4ee798:	eef1fa10 	fmstat
  4ee79c:	ceb76a00 	fconstsgt	s12, #112
  4ee7a0:	ce366a66 	fsubsgt	s12, s12, s13
  4ee7a4:	ce456a86 	fmacsgt	s13, s11, s12
  4ee7a8:	ce288a26 	fmulsgt	s16, s16, s13
  4ee7ac:	ee686a0d 	fmuls	s13, s16, s26
  4ee7b0:	ee067aa9 	fmacs	s14, s13, s19
  4ee7b4:	eeb57ac0 	fcmpezs	s14
  4ee7b8:	eef1fa10 	fmstat
  4ee7bc:	ce277a0a 	fmulsgt	s14, s14, s20
  4ee7c0:	ee777a27 	fadds	s15, s14, s15
  4ee7c4:	edc67a0c 	fsts	s15, [r6, #48]
  4ee7c8:	ed927a00 	flds	s14, [r2]
  4ee7cc:	ee6a6a07 	fmuls	s13, s20, s14
  4ee7d0:	ed937a00 	flds	s14, [r3]
  4ee7d4:	eef47ae6 	fcmpes	s15, s13
  4ee7d8:	eef1fa10 	fmstat
  4ee7dc:	ceb07a66 	fcpysgt	s14, s13
  4ee7e0:	ca000002 	bgt	4ee7f0 <_ZN7Jetpack12UpdatePhysicEf+0x778>
  4ee7e4:	eef47ac7 	fcmpes	s15, s14
  4ee7e8:	eef1fa10 	fmstat
  4ee7ec:	5eb07a67 	fcpyspl	s14, s15
  4ee7f0:	eef48aea 	fcmpes	s17, s21
  4ee7f4:	ed867a0c 	fsts	s14, [r6, #48]
  4ee7f8:	eef1fa10 	fmstat
  4ee7fc:	da000162 	ble	4eed8c <_ZN7Jetpack12UpdatePhysicEf+0xd14>
  4ee800:	e3003000 	movw	r3, #0	; 0x0
  4ee804:	ee171a10 	fmrs	r1, s14
  4ee808:	e1a00004 	mov	r0, r4
  4ee80c:	e3a02000 	mov	r2, #0	; 0x0
  4ee810:	e34432c8 	movt	r3, #17096	; 0x42c8
  4ee814:	edcd9a00 	fsts	s19, [sp]
  4ee818:	eb04eff4 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4ee81c:	ee060a90 	fmsr	s13, r0
  4ee820:	e5860030 	str	r0, [r6, #48]
  4ee824:	e51f349c 	ldr	r3, [pc, #-1180]	; 4ee390 <_ZN7Jetpack12UpdatePhysicEf+0x318>
  4ee828:	e7953003 	ldr	r3, [r5, r3]
  4ee82c:	edd37a00 	flds	s15, [r3]
  4ee830:	eef48ae7 	fcmpes	s17, s15
  4ee834:	eef1fa10 	fmstat
  4ee838:	da0000c9 	ble	4eeb64 <_ZN7Jetpack12UpdatePhysicEf+0xaec>
  4ee83c:	eef56ac0 	fcmpezs	s13
  4ee840:	eef1fa10 	fmstat
  4ee844:	da0000c6 	ble	4eeb64 <_ZN7Jetpack12UpdatePhysicEf+0xaec>
  4ee848:	e51f34bc 	ldr	r3, [pc, #-1212]	; 4ee394 <_ZN7Jetpack12UpdatePhysicEf+0x31c>
  4ee84c:	e795200a 	ldr	r2, [r5, sl]
  4ee850:	edd25a00 	flds	s11, [r2]
  4ee854:	e7952007 	ldr	r2, [r5, r7]
  4ee858:	ed927a00 	flds	s14, [r2]
  4ee85c:	e7952003 	ldr	r2, [r5, r3]
  4ee860:	ed926a00 	flds	s12, [r2]
  4ee864:	ee767a67 	fsubs	s15, s12, s15
  4ee868:	ee366a68 	fsubs	s12, s12, s17
  4ee86c:	eec67a27 	fdivs	s15, s12, s15
  4ee870:	ee677aa5 	fmuls	s15, s15, s11
  4ee874:	eef47ae6 	fcmpes	s15, s13
  4ee878:	eef1fa10 	fmstat
  4ee87c:	4eb07a67 	fcpysmi	s14, s15
  4ee880:	5a00016d 	bpl	4eee3c <_ZN7Jetpack12UpdatePhysicEf+0xdc4>
  4ee884:	ed867a0c 	fsts	s14, [r6, #48]
  4ee888:	e7953003 	ldr	r3, [r5, r3]
  4ee88c:	edd37a00 	flds	s15, [r3]
  4ee890:	eef48ae7 	fcmpes	s17, s15
  4ee894:	eef1fa10 	fmstat
  4ee898:	4a0000ad 	bmi	4eeb54 <_ZN7Jetpack12UpdatePhysicEf+0xadc>
  4ee89c:	eeb57ac0 	fcmpezs	s14
  4ee8a0:	eef1fa10 	fmstat
  4ee8a4:	4a0000aa 	bmi	4eeb54 <_ZN7Jetpack12UpdatePhysicEf+0xadc>
  4ee8a8:	e2843c07 	add	r3, r4, #1792	; 0x700
  4ee8ac:	ed9f7ae4 	flds	s14, [pc, #912]
  4ee8b0:	e2833004 	add	r3, r3, #4	; 0x4
  4ee8b4:	ed938a00 	flds	s16, [r3]
  4ee8b8:	ee777a88 	fadds	s15, s15, s16
  4ee8bc:	ed867a0c 	fsts	s14, [r6, #48]
  4ee8c0:	edc67a05 	fsts	s15, [r6, #20]
  4ee8c4:	e5943000 	ldr	r3, [r4]
  4ee8c8:	e2842c07 	add	r2, r4, #1792	; 0x700
  4ee8cc:	e1a00004 	mov	r0, r4
  4ee8d0:	e2822004 	add	r2, r2, #4	; 0x4
  4ee8d4:	e594a02c 	ldr	sl, [r4, #44]
  4ee8d8:	ed928a00 	flds	s16, [r2]
  4ee8dc:	ed969a09 	flds	s18, [r6, #36]
  4ee8e0:	ee378ac8 	fsubs	s16, s15, s16
  4ee8e4:	e1a0e00f 	mov	lr, pc
  4ee8e8:	e593f0bc 	ldr	pc, [r3, #188]
  4ee8ec:	e1a01008 	mov	r1, r8
  4ee8f0:	eddf8ad3 	flds	s17, [pc, #844]
  4ee8f4:	e1a03000 	mov	r3, r0
  4ee8f8:	ed937a05 	flds	s14, [r3, #20]
  4ee8fc:	edd37a02 	flds	s15, [r3, #8]
  4ee900:	ee777a67 	fsubs	s15, s14, s15
  4ee904:	e1a0000a 	mov	r0, sl
  4ee908:	e3a03000 	mov	r3, #0	; 0x0
  4ee90c:	edcd8a00 	fsts	s17, [sp]
  4ee910:	ee172a90 	fmrs	r2, s15
  4ee914:	ebfba1c1 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4ee918:	ed9f7aca 	flds	s14, [pc, #808]
  4ee91c:	ee070a90 	fmsr	s15, r0
  4ee920:	ee379ac9 	fsubs	s18, s15, s18
  4ee924:	e5860024 	str	r0, [r6, #36]
  4ee928:	eeb09ac9 	fabss	s18, s18
  4ee92c:	eeb49ac7 	fcmpes	s18, s14
  4ee930:	eef1fa10 	fmstat
  4ee934:	ca000101 	bgt	4eed40 <_ZN7Jetpack12UpdatePhysicEf+0xcc8>
  4ee938:	e2843e89 	add	r3, r4, #2192	; 0x890
  4ee93c:	ed937a00 	flds	s14, [r3]
  4ee940:	eeb73ac7 	fcvtds	d3, s14
  4ee944:	edc47a67 	fsts	s15, [r4, #412]
  4ee948:	e2842c07 	add	r2, r4, #1792	; 0x700
  4ee94c:	e2822004 	add	r2, r2, #4	; 0x4
  4ee950:	edd28a00 	flds	s17, [r2]
  4ee954:	ec510b13 	vmov	r0, r1, d3
  4ee958:	ebfa07bb 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4ee95c:	eeb75b00 	fconstd	d5, #112
  4ee960:	ed966a09 	flds	s12, [r6, #36]
  4ee964:	eeb77ac8 	fcvtds	d7, s16
  4ee968:	eeb74ae8 	fcvtds	d4, s17
  4ee96c:	eeb76ac6 	fcvtds	d6, s12
  4ee970:	ec410b13 	vmov	d3, r0, r1
  4ee974:	ee355b43 	fsubd	d5, d5, d3
  4ee978:	ee047b05 	fmacd	d7, d4, d5
  4ee97c:	eeb47bc6 	fcmped	d7, d6
  4ee980:	eef1fa10 	fmstat
  4ee984:	5a000109 	bpl	4eedb0 <_ZN7Jetpack12UpdatePhysicEf+0xd38>
  4ee988:	e59f32c0 	ldr	r3, [pc, #704]	; 4eec50 <_ZN7Jetpack12UpdatePhysicEf+0xbd8>
  4ee98c:	edd67a0c 	flds	s15, [r6, #48]
  4ee990:	e7953003 	ldr	r3, [r5, r3]
  4ee994:	ed937a00 	flds	s14, [r3]
  4ee998:	eef47ac7 	fcmpes	s15, s14
  4ee99c:	eef1fa10 	fmstat
  4ee9a0:	5a00001b 	bpl	4eea14 <_ZN7Jetpack12UpdatePhysicEf+0x99c>
  4ee9a4:	eeb58ac0 	fcmpezs	s16
  4ee9a8:	eef1fa10 	fmstat
  4ee9ac:	da000018 	ble	4eea14 <_ZN7Jetpack12UpdatePhysicEf+0x99c>
  4ee9b0:	e7953007 	ldr	r3, [r5, r7]
  4ee9b4:	ee777ac7 	fsubs	s15, s15, s14
  4ee9b8:	ed936a00 	flds	s12, [r3]
  4ee9bc:	e59f1290 	ldr	r1, [pc, #656]	; 4eec54 <_ZN7Jetpack12UpdatePhysicEf+0xbdc>
  4ee9c0:	e59427d0 	ldr	r2, [r4, #2000]
  4ee9c4:	e1a00004 	mov	r0, r4
  4ee9c8:	e5943000 	ldr	r3, [r4]
  4ee9cc:	e7951001 	ldr	r1, [r5, r1]
  4ee9d0:	edd16a00 	flds	s13, [r1]
  4ee9d4:	e3520000 	cmp	r2, #0	; 0x0
  4ee9d8:	e3e02000 	mvn	r2, #0	; 0x0
  4ee9dc:	e593c0d0 	ldr	ip, [r3, #208]
  4ee9e0:	d3a03000 	movle	r3, #0	; 0x0
  4ee9e4:	c59437dc 	ldrgt	r3, [r4, #2012]
  4ee9e8:	ee367a47 	fsubs	s14, s12, s14
  4ee9ec:	c5933000 	ldrgt	r3, [r3]
  4ee9f0:	e58d2000 	str	r2, [sp]
  4ee9f4:	e3a0200a 	mov	r2, #10	; 0xa
  4ee9f8:	eec77a87 	fdivs	s15, s15, s14
  4ee9fc:	ee677aa7 	fmuls	s15, s15, s15
  4eea00:	ee677aa6 	fmuls	s15, s15, s13
  4eea04:	eefd7ae7 	ftosizs	s15, s15
  4eea08:	ee171a90 	fmrs	r1, s15
  4eea0c:	e12fff3c 	blx	ip
  4eea10:	edd67a0c 	flds	s15, [r6, #48]
  4eea14:	ed947a3d 	flds	s14, [r4, #244]
  4eea18:	ee277a87 	fmuls	s14, s15, s14
  4eea1c:	e7953007 	ldr	r3, [r5, r7]
  4eea20:	edd37a00 	flds	s15, [r3]
  4eea24:	e594c000 	ldr	ip, [r4]
  4eea28:	e1a00004 	mov	r0, r4
  4eea2c:	e3a02029 	mov	r2, #41	; 0x29
  4eea30:	e3a03000 	mov	r3, #0	; 0x0
  4eea34:	eec77a27 	fdivs	s15, s14, s15
  4eea38:	eef07ae7 	fabss	s15, s15
  4eea3c:	ee171a90 	fmrs	r1, s15
  4eea40:	e1a0e00f 	mov	lr, pc
  4eea44:	e59cf1b8 	ldr	pc, [ip, #440]
  4eea48:	e250a000 	subs	sl, r0, #0	; 0x0
  4eea4c:	0a000015 	beq	4eeaa8 <_ZN7Jetpack12UpdatePhysicEf+0xa30>
  4eea50:	ebfa88b6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4eea54:	e28d806c 	add	r8, sp, #108	; 0x6c
  4eea58:	e28d7018 	add	r7, sp, #24	; 0x18
  4eea5c:	e1a01004 	mov	r1, r4
  4eea60:	e5943000 	ldr	r3, [r4]
  4eea64:	e1a09000 	mov	r9, r0
  4eea68:	e1a00008 	mov	r0, r8
  4eea6c:	e1a0e00f 	mov	lr, pc
  4eea70:	e593f06c 	ldr	pc, [r3, #108]
  4eea74:	e1a00007 	mov	r0, r7
  4eea78:	e1a01009 	mov	r1, r9
  4eea7c:	e1a0200a 	mov	r2, sl
  4eea80:	e1a03008 	mov	r3, r8
  4eea84:	e3a0c000 	mov	ip, #0	; 0x0
  4eea88:	eddf7a6d 	flds	s15, [pc, #436]
  4eea8c:	e58dc000 	str	ip, [sp]
  4eea90:	edcd7a02 	fsts	s15, [sp, #8]
  4eea94:	e3a0c001 	mov	ip, #1	; 0x1
  4eea98:	e58dc004 	str	ip, [sp, #4]
  4eea9c:	eb00b9f1 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4eeaa0:	e1a00007 	mov	r0, r7
  4eeaa4:	eb10a753 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eeaa8:	e2842e89 	add	r2, r4, #2192	; 0x890
  4eeaac:	edd27a00 	flds	s15, [r2]
  4eeab0:	eeb73ae7 	fcvtds	d3, s15
  4eeab4:	ec510b13 	vmov	r0, r1, d3
  4eeab8:	ebfa0763 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  4eeabc:	e2842c07 	add	r2, r4, #1792	; 0x700
  4eeac0:	e2822004 	add	r2, r2, #4	; 0x4
  4eeac4:	edd66a09 	flds	s13, [r6, #36]
  4eeac8:	ed925a00 	flds	s10, [r2]
  4eeacc:	eeb77ae6 	fcvtds	d7, s13
  4eead0:	eeb75ac5 	fcvtds	d5, s10
  4eead4:	ec410b13 	vmov	d3, r0, r1
  4eead8:	ee057b03 	fmacd	d7, d5, d3
  4eeadc:	eeb77bc7 	fcvtsd	s14, d7
  4eeae0:	ed867a05 	fsts	s14, [r6, #20]
  4eeae4:	e594302c 	ldr	r3, [r4, #44]
  4eeae8:	e3530000 	cmp	r3, #0	; 0x0
  4eeaec:	0a0000d0 	beq	4eee34 <_ZN7Jetpack12UpdatePhysicEf+0xdbc>
  4eeaf0:	e5933094 	ldr	r3, [r3, #148]
  4eeaf4:	edd47a52 	flds	s15, [r4, #328]
  4eeaf8:	ed937a0b 	flds	s14, [r3, #44]
  4eeafc:	ee677a67 	fnmuls	s15, s14, s15
  4eeb00:	ed935a0a 	flds	s10, [r3, #40]
  4eeb04:	edd45a51 	flds	s11, [r4, #324]
  4eeb08:	ed947a53 	flds	s14, [r4, #332]
  4eeb0c:	ed936a0c 	flds	s12, [r3, #48]
  4eeb10:	ee457a65 	fnmacs	s15, s10, s11
  4eeb14:	ee467a47 	fnmacs	s15, s12, s14
  4eeb18:	ed9f7a4b 	flds	s14, [pc, #300]
  4eeb1c:	ee677a87 	fmuls	s15, s15, s14
  4eeb20:	edc67a0c 	fsts	s15, [r6, #48]
  4eeb24:	e59d2014 	ldr	r2, [sp, #20]
  4eeb28:	e7953002 	ldr	r3, [r5, r2]
  4eeb2c:	e3a02000 	mov	r2, #0	; 0x0
  4eeb30:	e5c62034 	strb	r2, [r6, #52]
  4eeb34:	edd37a00 	flds	s15, [r3]
  4eeb38:	ee766aa7 	fadds	s13, s13, s15
  4eeb3c:	edd67a05 	flds	s15, [r6, #20]
  4eeb40:	eef47ae6 	fcmpes	s15, s13
  4eeb44:	eef1fa10 	fmstat
  4eeb48:	93a03001 	movls	r3, #1	; 0x1
  4eeb4c:	95c63034 	strbls	r3, [r6, #52]
  4eeb50:	eafffd53 	b	4ee0a4 <_ZN7Jetpack12UpdatePhysicEf+0x2c>
  4eeb54:	edd67a05 	flds	s15, [r6, #20]
  4eeb58:	ee497a87 	fmacs	s15, s19, s14
  4eeb5c:	edc67a05 	fsts	s15, [r6, #20]
  4eeb60:	eaffff57 	b	4ee8c4 <_ZN7Jetpack12UpdatePhysicEf+0x84c>
  4eeb64:	e59f30ec 	ldr	r3, [pc, #236]	; 4eec58 <_ZN7Jetpack12UpdatePhysicEf+0xbe0>
  4eeb68:	eeb07a66 	fcpys	s14, s13
  4eeb6c:	eaffff45 	b	4ee888 <_ZN7Jetpack12UpdatePhysicEf+0x810>
  4eeb70:	edd67a0c 	flds	s15, [r6, #48]
  4eeb74:	eef57ac0 	fcmpezs	s15
  4eeb78:	eddf6a31 	flds	s13, [pc, #196]
  4eeb7c:	eef1fa10 	fmstat
  4eeb80:	ee367a89 	fadds	s14, s13, s18
  4eeb84:	4afffef4 	bmi	4ee75c <_ZN7Jetpack12UpdatePhysicEf+0x6e4>
  4eeb88:	e59fa0cc 	ldr	sl, [pc, #204]	; 4eec5c <_ZN7Jetpack12UpdatePhysicEf+0xbe4>
  4eeb8c:	e59f70cc 	ldr	r7, [pc, #204]	; 4eec60 <_ZN7Jetpack12UpdatePhysicEf+0xbe8>
  4eeb90:	e795300a 	ldr	r3, [r5, sl]
  4eeb94:	edd36a00 	flds	s13, [r3]
  4eeb98:	ee366ae7 	fsubs	s12, s13, s15
  4eeb9c:	e59f30c0 	ldr	r3, [pc, #192]	; 4eec64 <_ZN7Jetpack12UpdatePhysicEf+0xbec>
  4eeba0:	e7953003 	ldr	r3, [r5, r3]
  4eeba4:	edd35a00 	flds	s11, [r3]
  4eeba8:	eec66a26 	fdivs	s13, s12, s13
  4eebac:	eafffef3 	b	4ee780 <_ZN7Jetpack12UpdatePhysicEf+0x708>
  4eebb0:	e59437d0 	ldr	r3, [r4, #2000]
  4eebb4:	eeb77a00 	fconsts	s14, #112
  4eebb8:	e3530000 	cmp	r3, #0	; 0x0
  4eebbc:	cafffe39 	bgt	4ee4a8 <_ZN7Jetpack12UpdatePhysicEf+0x430>
  4eebc0:	ed9f7a1f 	flds	s14, [pc, #124]
  4eebc4:	eafffe46 	b	4ee4e4 <_ZN7Jetpack12UpdatePhysicEf+0x46c>
  4eebc8:	ed9f7a1d 	flds	s14, [pc, #116]
  4eebcc:	e28d30b0 	add	r3, sp, #176	; 0xb0
  4eebd0:	eef07a47 	fcpys	s15, s14
  4eebd4:	ed8d7a2c 	fsts	s14, [sp, #176]
  4eebd8:	ed8d7a2d 	fsts	s14, [sp, #180]
  4eebdc:	eafffe5d 	b	4ee558 <_ZN7Jetpack12UpdatePhysicEf+0x4e0>
  4eebe0:	e2842d22 	add	r2, r4, #2176	; 0x880
  4eebe4:	e59f307c 	ldr	r3, [pc, #124]	; 4eec68 <_ZN7Jetpack12UpdatePhysicEf+0xbf0>
  4eebe8:	e2822004 	add	r2, r2, #4	; 0x4
  4eebec:	edd27a00 	flds	s15, [r2]
  4eebf0:	ee2c7aa7 	fmuls	s14, s25, s15
  4eebf4:	e7953003 	ldr	r3, [r5, r3]
  4eebf8:	edd37a00 	flds	s15, [r3]
  4eebfc:	ee277a27 	fmuls	s14, s14, s15
  4eec00:	eafffe37 	b	4ee4e4 <_ZN7Jetpack12UpdatePhysicEf+0x46c>
  4eec04:	e2833054 	add	r3, r3, #84	; 0x54
  4eec08:	e28d609c 	add	r6, sp, #156	; 0x9c
  4eec0c:	e8930003 	ldm	r3, {r0, r1}
  4eec10:	e8860003 	stm	r6, {r0, r1}
  4eec14:	e1a00006 	mov	r0, r6
  4eec18:	ebfa6bc3 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  4eec1c:	eddd7a27 	flds	s15, [sp, #156]
  4eec20:	ee277aa8 	fmuls	s14, s15, s17
  4eec24:	eddd7a28 	flds	s15, [sp, #160]
  4eec28:	e5940184 	ldr	r0, [r4, #388]
  4eec2c:	e1a01006 	mov	r1, r6
  4eec30:	ee677aa8 	fmuls	s15, s15, s17
  4eec34:	ed8d7a27 	fsts	s14, [sp, #156]
  4eec38:	edcd7a28 	fsts	s15, [sp, #160]
  4eec3c:	ebfcc0ce 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4eec40:	eafffe7d 	b	4ee63c <_ZN7Jetpack12UpdatePhysicEf+0x5c4>
  4eec44:	00000000 	.word	0x00000000
  4eec48:	447a0000 	.word	0x447a0000
  4eec4c:	42c80000 	.word	0x42c80000
  4eec50:	000027b4 	.word	0x000027b4
  4eec54:	00000b9c 	.word	0x00000b9c
  4eec58:	0000357c 	.word	0x0000357c
  4eec5c:	000014d8 	.word	0x000014d8
  4eec60:	000046bc 	.word	0x000046bc
  4eec64:	00004138 	.word	0x00004138
  4eec68:	00004354 	.word	0x00004354
  4eec6c:	c3960000 	.word	0xc3960000
  4eec70:	e28d609c 	add	r6, sp, #156	; 0x9c
  4eec74:	e1a01004 	mov	r1, r4
  4eec78:	e1a00006 	mov	r0, r6
  4eec7c:	e5943000 	ldr	r3, [r4]
  4eec80:	e1a0e00f 	mov	lr, pc
  4eec84:	e593f06c 	ldr	pc, [r3, #108]
  4eec88:	e1a01006 	mov	r1, r6
  4eec8c:	e594002c 	ldr	r0, [r4, #44]
  4eec90:	ebfba20f 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4eec94:	ed9d7a29 	flds	s14, [sp, #164]
  4eec98:	ee070a90 	fmsr	s15, r0
  4eec9c:	eef47ac7 	fcmpes	s15, s14
  4eeca0:	eef1fa10 	fmstat
  4eeca4:	dafffd1b 	ble	4ee118 <_ZN7Jetpack12UpdatePhysicEf+0xa0>
  4eeca8:	ee777a67 	fsubs	s15, s14, s15
  4eecac:	ed5f6a12 	flds	s13, [pc, #-72]
  4eecb0:	e594387c 	ldr	r3, [r4, #2172]
  4eecb4:	e3730001 	cmn	r3, #1	; 0x1
  4eecb8:	03a03ffa 	moveq	r3, #1000	; 0x3e8
  4eecbc:	0584387c 	streq	r3, [r4, #2172]
  4eecc0:	eef47ae6 	fcmpes	s15, s13
  4eecc4:	eef1fa10 	fmstat
  4eecc8:	4ef76a00 	fconstsmi	s13, #112
  4eeccc:	5a000077 	bpl	4eeeb0 <_ZN7Jetpack12UpdatePhysicEf+0xe38>
  4eecd0:	e5942820 	ldr	r2, [r4, #2080]
  4eecd4:	e3520003 	cmp	r2, #3	; 0x3
  4eecd8:	13a02003 	movne	r2, #3	; 0x3
  4eecdc:	15842820 	strne	r2, [r4, #2080]
  4eece0:	1594387c 	ldrne	r3, [r4, #2172]
  4eece4:	ee033a10 	fmsr	s6, r3
  4eece8:	eeb85bc3 	fsitod	d5, s6
  4eecec:	ed9f7b7f 	vldr	d7, [pc, #508]	; 4eeef0 <_ZN7Jetpack12UpdatePhysicEf+0xe78>
  4eecf0:	e2842e83 	add	r2, r4, #2096	; 0x830
  4eecf4:	e282200c 	add	r2, r2, #12	; 0xc
  4eecf8:	ed926a00 	flds	s12, [r2]
  4eecfc:	ee255b07 	fmuld	d5, d5, d7
  4eed00:	ed9f7b7c 	vldr	d7, [pc, #496]	; 4eeef8 <_ZN7Jetpack12UpdatePhysicEf+0xe80>
  4eed04:	ee857b07 	fdivd	d7, d5, d7
  4eed08:	ed9f5b7c 	vldr	d5, [pc, #496]	; 4eef00 <_ZN7Jetpack12UpdatePhysicEf+0xe88>
  4eed0c:	eeb7da00 	fconsts	s26, #112
  4eed10:	ee3dda66 	fsubs	s26, s26, s13
  4eed14:	eeb74acd 	fcvtds	d4, s26
  4eed18:	ee047b05 	fmacd	d7, d4, d5
  4eed1c:	eeb77bc7 	fcvtsd	s14, d7
  4eed20:	eeb47a46 	fcmps	s14, s12
  4eed24:	ee688a8d 	fmuls	s17, s17, s26
  4eed28:	eef1fa10 	fmstat
  4eed2c:	1e173a10 	fmrsne	r3, s14
  4eed30:	1584383c 	strne	r3, [r4, #2108]
  4eed34:	13a03001 	movne	r3, #1	; 0x1
  4eed38:	15c43840 	strbne	r3, [r4, #2112]
  4eed3c:	eafffd02 	b	4ee14c <_ZN7Jetpack12UpdatePhysicEf+0xd4>
  4eed40:	e5943000 	ldr	r3, [r4]
  4eed44:	e1a00004 	mov	r0, r4
  4eed48:	e594a02c 	ldr	sl, [r4, #44]
  4eed4c:	e1a0e00f 	mov	lr, pc
  4eed50:	e593f0bc 	ldr	pc, [r3, #188]
  4eed54:	e1a01000 	mov	r1, r0
  4eed58:	e28d0078 	add	r0, sp, #120	; 0x78
  4eed5c:	e1a02001 	mov	r2, r1
  4eed60:	e281100c 	add	r1, r1, #12	; 0xc
  4eed64:	ebfc16c1 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4eed68:	e1a0000a 	mov	r0, sl
  4eed6c:	e1a01008 	mov	r1, r8
  4eed70:	e59d2080 	ldr	r2, [sp, #128]
  4eed74:	e3a03000 	mov	r3, #0	; 0x0
  4eed78:	edcd8a00 	fsts	s17, [sp]
  4eed7c:	ebfba0a7 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4eed80:	ee070a90 	fmsr	s15, r0
  4eed84:	e5860024 	str	r0, [r6, #36]
  4eed88:	eafffeea 	b	4ee938 <_ZN7Jetpack12UpdatePhysicEf+0x8c0>
  4eed8c:	e594302c 	ldr	r3, [r4, #44]
  4eed90:	e3a01006 	mov	r1, #6	; 0x6
  4eed94:	e5930094 	ldr	r0, [r3, #148]
  4eed98:	ebfb83be 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4eed9c:	e3500000 	cmp	r0, #0	; 0x0
  4eeda0:	1dd66a0c 	fldsne	s13, [r6, #48]
  4eeda4:	1afffe9e 	bne	4ee824 <_ZN7Jetpack12UpdatePhysicEf+0x7ac>
  4eeda8:	ed967a0c 	flds	s14, [r6, #48]
  4eedac:	eafffe93 	b	4ee800 <_ZN7Jetpack12UpdatePhysicEf+0x788>
  4eedb0:	e5943000 	ldr	r3, [r4]
  4eedb4:	e1a00004 	mov	r0, r4
  4eedb8:	e1a0e00f 	mov	lr, pc
  4eedbc:	e593f0bc 	ldr	pc, [r3, #188]
  4eedc0:	ee388a28 	fadds	s16, s16, s17
  4eedc4:	e1a01000 	mov	r1, r0
  4eedc8:	e1a02000 	mov	r2, r0
  4eedcc:	e281100c 	add	r1, r1, #12	; 0xc
  4eedd0:	e28d0060 	add	r0, sp, #96	; 0x60
  4eedd4:	ebfc16a5 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4eedd8:	eddd7a1a 	flds	s15, [sp, #104]
  4eeddc:	ee388a27 	fadds	s16, s16, s15
  4eede0:	e594302c 	ldr	r3, [r4, #44]
  4eede4:	e5933094 	ldr	r3, [r3, #148]
  4eede8:	ed939a95 	flds	s18, [r3, #596]
  4eedec:	eeb48ac9 	fcmpes	s16, s18
  4eedf0:	eef1fa10 	fmstat
  4eedf4:	ddd66a09 	fldsle	s13, [r6, #36]
  4eedf8:	daffff49 	ble	4eeb24 <_ZN7Jetpack12UpdatePhysicEf+0xaac>
  4eedfc:	e5943000 	ldr	r3, [r4]
  4eee00:	e1a00004 	mov	r0, r4
  4eee04:	e1a0e00f 	mov	lr, pc
  4eee08:	e593f0bc 	ldr	pc, [r3, #188]
  4eee0c:	e1a01000 	mov	r1, r0
  4eee10:	e1a02000 	mov	r2, r0
  4eee14:	e281100c 	add	r1, r1, #12	; 0xc
  4eee18:	e28d0054 	add	r0, sp, #84	; 0x54
  4eee1c:	ebfc1693 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4eee20:	eddd7a17 	flds	s15, [sp, #92]
  4eee24:	ee399a67 	fsubs	s18, s18, s15
  4eee28:	edd66a09 	flds	s13, [r6, #36]
  4eee2c:	ed869a05 	fsts	s18, [r6, #20]
  4eee30:	eaffff3b 	b	4eeb24 <_ZN7Jetpack12UpdatePhysicEf+0xaac>
  4eee34:	eddf7a33 	flds	s15, [pc, #204]
  4eee38:	eaffff38 	b	4eeb20 <_ZN7Jetpack12UpdatePhysicEf+0xaa8>
  4eee3c:	eeb47ae6 	fcmpes	s14, s13
  4eee40:	eef1fa10 	fmstat
  4eee44:	deb07a66 	fcpysle	s14, s13
  4eee48:	eafffe8d 	b	4ee884 <_ZN7Jetpack12UpdatePhysicEf+0x80c>
  4eee4c:	eef15a46 	fnegs	s11, s12
  4eee50:	eef47ae5 	fcmpes	s15, s11
  4eee54:	eef1fa10 	fmstat
  4eee58:	4e766a86 	faddsmi	s13, s13, s12
  4eee5c:	4e367a89 	faddsmi	s14, s13, s18
  4eee60:	eafffe3a 	b	4ee750 <_ZN7Jetpack12UpdatePhysicEf+0x6d8>
  4eee64:	eeb59ac0 	fcmpezs	s18
  4eee68:	eef1fa10 	fmstat
  4eee6c:	dafffdd7 	ble	4ee5d0 <_ZN7Jetpack12UpdatePhysicEf+0x558>
  4eee70:	e5940184 	ldr	r0, [r4, #388]
  4eee74:	edd07a16 	flds	s15, [r0, #88]
  4eee78:	ee677aa7 	fmuls	s15, s15, s15
  4eee7c:	ed907a15 	flds	s14, [r0, #84]
  4eee80:	edd06a22 	flds	s13, [r0, #136]
  4eee84:	ee477a07 	fmacs	s15, s14, s14
  4eee88:	eef17ae7 	fsqrts	s15, s15
  4eee8c:	eeb77a00 	fconsts	s14, #112
  4eee90:	ee877a27 	fdivs	s14, s14, s15
  4eee94:	ee777a27 	fadds	s15, s14, s15
  4eee98:	ed9d7a2d 	flds	s14, [sp, #180]
  4eee9c:	ee677aa6 	fmuls	s15, s15, s13
  4eeea0:	ee47aa87 	fmacs	s21, s15, s14
  4eeea4:	ed9d7a2c 	flds	s14, [sp, #176]
  4eeea8:	ee07ba87 	fmacs	s22, s15, s14
  4eeeac:	eafffdc8 	b	4ee5d4 <_ZN7Jetpack12UpdatePhysicEf+0x55c>
  4eeeb0:	eec76aa6 	fdivs	s13, s15, s13
  4eeeb4:	eef77a00 	fconsts	s15, #112
  4eeeb8:	eef46a67 	fcmps	s13, s15
  4eeebc:	eef1fa10 	fmstat
  4eeec0:	1affff87 	bne	4eece4 <_ZN7Jetpack12UpdatePhysicEf+0xc6c>
  4eeec4:	eaffff81 	b	4eecd0 <_ZN7Jetpack12UpdatePhysicEf+0xc58>
  4eeec8:	e59f003c 	ldr	r0, [pc, #60]	; 4eef0c <_ZN7Jetpack12UpdatePhysicEf+0xe94>
  4eeecc:	e3a010a6 	mov	r1, #166	; 0xa6
  4eeed0:	e59f2038 	ldr	r2, [pc, #56]	; 4eef10 <_ZN7Jetpack12UpdatePhysicEf+0xe98>
  4eeed4:	e59f3038 	ldr	r3, [pc, #56]	; 4eef14 <_ZN7Jetpack12UpdatePhysicEf+0xe9c>
  4eeed8:	e08f0000 	add	r0, pc, r0
  4eeedc:	e08f2002 	add	r2, pc, r2
  4eeee0:	e08f3003 	add	r3, pc, r3
  4eeee4:	ebfa0925 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eeee8:	e5943024 	ldr	r3, [r4, #36]
  4eeeec:	eafffd33 	b	4ee3c0 <_ZN7Jetpack12UpdatePhysicEf+0x348>
  4eeef0:	33333333 	.word	0x33333333
  4eeef4:	3fe33333 	.word	0x3fe33333
  4eeef8:	00000000 	.word	0x00000000
  4eeefc:	408f4000 	.word	0x408f4000
  4eef00:	9999999a 	.word	0x9999999a
  4eef04:	3fd99999 	.word	0x3fd99999
  4eef08:	00000000 	.word	0x00000000
  4eef0c:	0083aebc 	.word	0x0083aebc
  4eef10:	00855ba4 	.word	0x00855ba4
  4eef14:	0083aef0 	.word	0x0083aef0
