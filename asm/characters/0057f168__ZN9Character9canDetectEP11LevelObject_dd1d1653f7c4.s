/* _ZN9Character9canDetectEP11LevelObject
 * Character::canDetect(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29326
 * Address: 0x0057f168  Size: 0x280
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29326
 * Status: analysis listing
 */

0057f168 <_ZN9Character9canDetectEP11LevelObject>:
  57f168:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  57f16c:	e591c04c 	ldr	ip, [r1, #76]
  57f170:	e3a08002 	mov	r8, #2	; 0x2
  57f174:	e3a09000 	mov	r9, #0	; 0x0
  57f178:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  57f17c:	e1a04001 	mov	r4, r1
  57f180:	e1cc61d8 	ldrd	r6, [ip, #24]
  57f184:	e1a05000 	mov	r5, r0
  57f188:	e0062008 	and	r2, r6, r8
  57f18c:	e0073009 	and	r3, r7, r9
  57f190:	e1928003 	orrs	r8, r2, r3
  57f194:	0a000005 	beq	57f1b0 <_ZN9Character9canDetectEP11LevelObject+0x48>
  57f198:	e5d13903 	ldrb	r3, [r1, #2307]
  57f19c:	e3530000 	cmp	r3, #0	; 0x0
  57f1a0:	0a000026 	beq	57f240 <_ZN9Character9canDetectEP11LevelObject+0xd8>
  57f1a4:	e3a00000 	mov	r0, #0	; 0x0
  57f1a8:	e28dd04c 	add	sp, sp, #76	; 0x4c
  57f1ac:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  57f1b0:	e3a08008 	mov	r8, #8	; 0x8
  57f1b4:	e3a09000 	mov	r9, #0	; 0x0
  57f1b8:	e0062008 	and	r2, r6, r8
  57f1bc:	e0073009 	and	r3, r7, r9
  57f1c0:	e1926003 	orrs	r6, r2, r3
  57f1c4:	1a000046 	bne	57f2e4 <_ZN9Character9canDetectEP11LevelObject+0x17c>
  57f1c8:	e5dc3020 	ldrb	r3, [ip, #32]
  57f1cc:	e3530000 	cmp	r3, #0	; 0x0
  57f1d0:	0afffff3 	beq	57f1a4 <_ZN9Character9canDetectEP11LevelObject+0x3c>
  57f1d4:	e5903000 	ldr	r3, [r0]
  57f1d8:	e1a0e00f 	mov	lr, pc
  57f1dc:	e593f140 	ldr	pc, [r3, #320]
  57f1e0:	e1540000 	cmp	r4, r0
  57f1e4:	0affffee 	beq	57f1a4 <_ZN9Character9canDetectEP11LevelObject+0x3c>
  57f1e8:	e28d700c 	add	r7, sp, #12	; 0xc
  57f1ec:	e1a01004 	mov	r1, r4
  57f1f0:	e1a00007 	mov	r0, r7
  57f1f4:	e5943000 	ldr	r3, [r4]
  57f1f8:	e1a0e00f 	mov	lr, pc
  57f1fc:	e593f06c 	ldr	pc, [r3, #108]
  57f200:	e1a01005 	mov	r1, r5
  57f204:	e5953000 	ldr	r3, [r5]
  57f208:	e1a0000d 	mov	r0, sp
  57f20c:	e1a0e00f 	mov	lr, pc
  57f210:	e593f06c 	ldr	pc, [r3, #108]
  57f214:	e1a00007 	mov	r0, r7
  57f218:	e1a0100d 	mov	r1, sp
  57f21c:	e1a0600d 	mov	r6, sp
  57f220:	ebf9d6ea 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  57f224:	eddf7a6b 	flds	s15, [pc, #428]
  57f228:	ee070a10 	fmsr	s14, r0
  57f22c:	eeb47ae7 	fcmpes	s14, s15
  57f230:	eef1fa10 	fmstat
  57f234:	53a00000 	movpl	r0, #0	; 0x0
  57f238:	43a00001 	movmi	r0, #1	; 0x1
  57f23c:	eaffffd9 	b	57f1a8 <_ZN9Character9canDetectEP11LevelObject+0x40>
  57f240:	e59f3194 	ldr	r3, [pc, #404]	; 57f3dc <_ZN9Character9canDetectEP11LevelObject+0x274>
  57f244:	e79f6003 	ldr	r6, [pc, r3]
  57f248:	e5960000 	ldr	r0, [r6]
  57f24c:	e3500000 	cmp	r0, #0	; 0x0
  57f250:	0a00003e 	beq	57f350 <_ZN9Character9canDetectEP11LevelObject+0x1e8>
  57f254:	e59518d0 	ldr	r1, [r5, #2256]
  57f258:	e59428d0 	ldr	r2, [r4, #2256]
  57f25c:	ebfc2baf 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  57f260:	e3500000 	cmp	r0, #0	; 0x0
  57f264:	1affffce 	bne	57f1a4 <_ZN9Character9canDetectEP11LevelObject+0x3c>
  57f268:	e5d436df 	ldrb	r3, [r4, #1759]
  57f26c:	e3530000 	cmp	r3, #0	; 0x0
  57f270:	1affffcb 	bne	57f1a4 <_ZN9Character9canDetectEP11LevelObject+0x3c>
  57f274:	e1a00004 	mov	r0, r4
  57f278:	ebffaea1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57f27c:	e3500000 	cmp	r0, #0	; 0x0
  57f280:	0a00003f 	beq	57f384 <_ZN9Character9canDetectEP11LevelObject+0x21c>
  57f284:	e5952050 	ldr	r2, [r5, #80]
  57f288:	e59f3150 	ldr	r3, [pc, #336]	; 57f3e0 <_ZN9Character9canDetectEP11LevelObject+0x278>
  57f28c:	e79f3003 	ldr	r3, [pc, r3]
  57f290:	e1a01302 	lsl	r1, r2, #6
  57f294:	e5933010 	ldr	r3, [r3, #16]
  57f298:	e0412182 	sub	r2, r1, r2, lsl #3
  57f29c:	e0833002 	add	r3, r3, r2
  57f2a0:	e5932028 	ldr	r2, [r3, #40]
  57f2a4:	e5933024 	ldr	r3, [r3, #36]
  57f2a8:	e1530002 	cmp	r3, r2
  57f2ac:	0a000007 	beq	57f2d0 <_ZN9Character9canDetectEP11LevelObject+0x168>
  57f2b0:	e5933000 	ldr	r3, [r3]
  57f2b4:	e3530000 	cmp	r3, #0	; 0x0
  57f2b8:	ba000004 	blt	57f2d0 <_ZN9Character9canDetectEP11LevelObject+0x168>
  57f2bc:	ebf84728 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  57f2c0:	e5d0306b 	ldrb	r3, [r0, #107]
  57f2c4:	e3530000 	cmp	r3, #0	; 0x0
  57f2c8:	13a00001 	movne	r0, #1	; 0x1
  57f2cc:	1affffb5 	bne	57f1a8 <_ZN9Character9canDetectEP11LevelObject+0x40>
  57f2d0:	ebf8447f 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  57f2d4:	e59518d0 	ldr	r1, [r5, #2256]
  57f2d8:	e59428d0 	ldr	r2, [r4, #2256]
  57f2dc:	ebfc2ba2 	bl	48a16c <_ZN15FactionsManager9isHostileEii>
  57f2e0:	eaffffb0 	b	57f1a8 <_ZN9Character9canDetectEP11LevelObject+0x40>
  57f2e4:	e5913000 	ldr	r3, [r1]
  57f2e8:	e28d0024 	add	r0, sp, #36	; 0x24
  57f2ec:	e1a0e00f 	mov	lr, pc
  57f2f0:	e593f06c 	ldr	pc, [r3, #108]
  57f2f4:	e28d0018 	add	r0, sp, #24	; 0x18
  57f2f8:	e1a01005 	mov	r1, r5
  57f2fc:	e5953000 	ldr	r3, [r5]
  57f300:	e1a0e00f 	mov	lr, pc
  57f304:	e593f06c 	ldr	pc, [r3, #108]
  57f308:	ed9d7a0a 	flds	s14, [sp, #40]
  57f30c:	eddd7a07 	flds	s15, [sp, #28]
  57f310:	ee777a67 	fsubs	s15, s14, s15
  57f314:	eddd6a09 	flds	s13, [sp, #36]
  57f318:	ed9d7a06 	flds	s14, [sp, #24]
  57f31c:	ee677aa7 	fmuls	s15, s15, s15
  57f320:	ee367ac7 	fsubs	s14, s13, s14
  57f324:	eddd6a0b 	flds	s13, [sp, #44]
  57f328:	ee477a07 	fmacs	s15, s14, s14
  57f32c:	ed9d7a08 	flds	s14, [sp, #32]
  57f330:	ee367ac7 	fsubs	s14, s13, s14
  57f334:	ee477a07 	fmacs	s15, s14, s14
  57f338:	ed9f7a26 	flds	s14, [pc, #152]
  57f33c:	eef47ac7 	fcmpes	s15, s14
  57f340:	eef1fa10 	fmstat
  57f344:	53a00000 	movpl	r0, #0	; 0x0
  57f348:	43a00001 	movmi	r0, #1	; 0x1
  57f34c:	eaffff95 	b	57f1a8 <_ZN9Character9canDetectEP11LevelObject+0x40>
  57f350:	e59f108c 	ldr	r1, [pc, #140]	; 57f3e4 <_ZN9Character9canDetectEP11LevelObject+0x27c>
  57f354:	e3a00001 	mov	r0, #1	; 0x1
  57f358:	e3a02036 	mov	r2, #54	; 0x36
  57f35c:	e1a03000 	mov	r3, r0
  57f360:	e08f1001 	add	r1, pc, r1
  57f364:	ebf833d0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57f368:	e1a07000 	mov	r7, r0
  57f36c:	ebfc2a6d 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  57f370:	e1a00007 	mov	r0, r7
  57f374:	e5867000 	str	r7, [r6]
  57f378:	ebfc2a6d 	bl	489d34 <_ZN15FactionsManager4initEv>
  57f37c:	e5960000 	ldr	r0, [r6]
  57f380:	eaffffb3 	b	57f254 <_ZN9Character9canDetectEP11LevelObject+0xec>
  57f384:	e28d703c 	add	r7, sp, #60	; 0x3c
  57f388:	e1a01004 	mov	r1, r4
  57f38c:	e1a00007 	mov	r0, r7
  57f390:	e28d6030 	add	r6, sp, #48	; 0x30
  57f394:	e5943000 	ldr	r3, [r4]
  57f398:	e1a0e00f 	mov	lr, pc
  57f39c:	e593f06c 	ldr	pc, [r3, #108]
  57f3a0:	e5953000 	ldr	r3, [r5]
  57f3a4:	e1a00006 	mov	r0, r6
  57f3a8:	e1a01005 	mov	r1, r5
  57f3ac:	e1a0e00f 	mov	lr, pc
  57f3b0:	e593f06c 	ldr	pc, [r3, #108]
  57f3b4:	e1a00007 	mov	r0, r7
  57f3b8:	e1a01006 	mov	r1, r6
  57f3bc:	ebf9d683 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  57f3c0:	eddf7a04 	flds	s15, [pc, #16]
  57f3c4:	ee070a10 	fmsr	s14, r0
  57f3c8:	eeb47a67 	fcmps	s14, s15
  57f3cc:	eef1fa10 	fmstat
  57f3d0:	5affff73 	bpl	57f1a4 <_ZN9Character9canDetectEP11LevelObject+0x3c>
  57f3d4:	eaffffaa 	b	57f284 <_ZN9Character9canDetectEP11LevelObject+0x11c>
  57f3d8:	4b095440 	.word	0x4b095440
  57f3dc:	00909144 	.word	0x00909144
  57f3e0:	00909818 	.word	0x00909818
  57f3e4:	007aaba8 	.word	0x007aaba8
