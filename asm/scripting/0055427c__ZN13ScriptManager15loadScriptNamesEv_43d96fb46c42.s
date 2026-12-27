/* _ZN13ScriptManager15loadScriptNamesEv
 * ScriptManager::loadScriptNames()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15570
 * Address: 0x0055427c  Size: 0x3fc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 15570
 * Status: analysis listing
 */

0055427c <_ZN13ScriptManager15loadScriptNamesEv>:
  55427c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  554280:	e1a07000 	mov	r7, r0
  554284:	e24dd034 	sub	sp, sp, #52	; 0x34
  554288:	e59f03d0 	ldr	r0, [pc, #976]	; 554660 <_ZN13ScriptManager15loadScriptNamesEv+0x3e4>
  55428c:	e5972588 	ldr	r2, [r7, #1416]
  554290:	e08f0000 	add	r0, pc, r0
  554294:	e58d0000 	str	r0, [sp]
  554298:	e5973584 	ldr	r3, [r7, #1412]
  55429c:	e0633002 	rsb	r3, r3, r2
  5542a0:	e1b03123 	lsrs	r3, r3, #2
  5542a4:	0a000001 	beq	5542b0 <_ZN13ScriptManager15loadScriptNamesEv+0x34>
  5542a8:	e28dd034 	add	sp, sp, #52	; 0x34
  5542ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5542b0:	e59f13ac 	ldr	r1, [pc, #940]	; 554664 <_ZN13ScriptManager15loadScriptNamesEv+0x3e8>
  5542b4:	e28d4028 	add	r4, sp, #40	; 0x28
  5542b8:	e7903001 	ldr	r3, [r0, r1]
  5542bc:	e58d1014 	str	r1, [sp, #20]
  5542c0:	e59f13a0 	ldr	r1, [pc, #928]	; 554668 <_ZN13ScriptManager15loadScriptNamesEv+0x3ec>
  5542c4:	e5933000 	ldr	r3, [r3]
  5542c8:	e08f1001 	add	r1, pc, r1
  5542cc:	e1a00003 	mov	r0, r3
  5542d0:	e5933000 	ldr	r3, [r3]
  5542d4:	e1a0e00f 	mov	lr, pc
  5542d8:	e593f01c 	ldr	pc, [r3, #28]
  5542dc:	e3a03000 	mov	r3, #0	; 0x0
  5542e0:	e1a01004 	mov	r1, r4
  5542e4:	e3a02004 	mov	r2, #4	; 0x4
  5542e8:	e58d002c 	str	r0, [sp, #44]
  5542ec:	e590c000 	ldr	ip, [r0]
  5542f0:	e1a0e00f 	mov	lr, pc
  5542f4:	e59cf014 	ldr	pc, [ip, #20]
  5542f8:	e3a03001 	mov	r3, #1	; 0x1
  5542fc:	e3530000 	cmp	r3, #0	; 0x0
  554300:	e58d301c 	str	r3, [sp, #28]
  554304:	1a00000f 	bne	554348 <_ZN13ScriptManager15loadScriptNamesEv+0xcc>
  554308:	e2843002 	add	r3, r4, #2	; 0x2
  55430c:	e2844001 	add	r4, r4, #1	; 0x1
  554310:	e5d31001 	ldrb	r1, [r3, #1]
  554314:	e1540003 	cmp	r4, r3
  554318:	e5542001 	ldrb	r2, [r4, #-1]
  55431c:	e0212002 	eor	r2, r1, r2
  554320:	e5442001 	strb	r2, [r4, #-1]
  554324:	e5d31001 	ldrb	r1, [r3, #1]
  554328:	e0222001 	eor	r2, r2, r1
  55432c:	e5c32001 	strb	r2, [r3, #1]
  554330:	e5541001 	ldrb	r1, [r4, #-1]
  554334:	e2433001 	sub	r3, r3, #1	; 0x1
  554338:	e0222001 	eor	r2, r2, r1
  55433c:	e5442001 	strb	r2, [r4, #-1]
  554340:	e2844001 	add	r4, r4, #1	; 0x1
  554344:	3afffff1 	bcc	554310 <_ZN13ScriptManager15loadScriptNamesEv+0x94>
  554348:	e5974588 	ldr	r4, [r7, #1416]
  55434c:	e5976584 	ldr	r6, [r7, #1412]
  554350:	e59fc314 	ldr	ip, [pc, #788]	; 55466c <_ZN13ScriptManager15loadScriptNamesEv+0x3f0>
  554354:	e0662004 	rsb	r2, r6, r4
  554358:	e59d0000 	ldr	r0, [sp]
  55435c:	e59d3028 	ldr	r3, [sp, #40]
  554360:	e1a02142 	asr	r2, r2, #2
  554364:	e790c00c 	ldr	ip, [r0, ip]
  554368:	e1530002 	cmp	r3, r2
  55436c:	e28c100c 	add	r1, ip, #12	; 0xc
  554370:	e58d1024 	str	r1, [sp, #36]
  554374:	3a000087 	bcc	554598 <_ZN13ScriptManager15loadScriptNamesEv+0x31c>
  554378:	e2870d16 	add	r0, r7, #1408	; 0x580
  55437c:	e0622003 	rsb	r2, r2, r3
  554380:	e2800004 	add	r0, r0, #4	; 0x4
  554384:	e1a01004 	mov	r1, r4
  554388:	e28d3024 	add	r3, sp, #36	; 0x24
  55438c:	e58dc008 	str	ip, [sp, #8]
  554390:	ebfcf874 	bl	492568 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  554394:	e59d4024 	ldr	r4, [sp, #36]
  554398:	e59d1008 	ldr	r1, [sp, #8]
  55439c:	e244400c 	sub	r4, r4, #12	; 0xc
  5543a0:	e1540001 	cmp	r4, r1
  5543a4:	1a000098 	bne	55460c <_ZN13ScriptManager15loadScriptNamesEv+0x390>
  5543a8:	e59d3028 	ldr	r3, [sp, #40]
  5543ac:	e3530000 	cmp	r3, #0	; 0x0
  5543b0:	da00006e 	ble	554570 <_ZN13ScriptManager15loadScriptNamesEv+0x2f4>
  5543b4:	e3a04000 	mov	r4, #0	; 0x0
  5543b8:	e28d2020 	add	r2, sp, #32	; 0x20
  5543bc:	e3a08001 	mov	r8, #1	; 0x1
  5543c0:	e2820002 	add	r0, r2, #2	; 0x2
  5543c4:	e0823008 	add	r3, r2, r8
  5543c8:	e58d2004 	str	r2, [sp, #4]
  5543cc:	e58d300c 	str	r3, [sp, #12]
  5543d0:	e58d0010 	str	r0, [sp, #16]
  5543d4:	e59dc02c 	ldr	ip, [sp, #44]
  5543d8:	e3a02004 	mov	r2, #4	; 0x4
  5543dc:	e59d1004 	ldr	r1, [sp, #4]
  5543e0:	e3a03000 	mov	r3, #0	; 0x0
  5543e4:	e1a0000c 	mov	r0, ip
  5543e8:	e59cc000 	ldr	ip, [ip]
  5543ec:	e1a0e00f 	mov	lr, pc
  5543f0:	e59cf014 	ldr	pc, [ip, #20]
  5543f4:	e3580000 	cmp	r8, #0	; 0x0
  5543f8:	e58d801c 	str	r8, [sp, #28]
  5543fc:	1a00000f 	bne	554440 <_ZN13ScriptManager15loadScriptNamesEv+0x1c4>
  554400:	e59d300c 	ldr	r3, [sp, #12]
  554404:	e59d2010 	ldr	r2, [sp, #16]
  554408:	e5d20001 	ldrb	r0, [r2, #1]
  55440c:	e1530002 	cmp	r3, r2
  554410:	e5531001 	ldrb	r1, [r3, #-1]
  554414:	e0201001 	eor	r1, r0, r1
  554418:	e5431001 	strb	r1, [r3, #-1]
  55441c:	e5d20001 	ldrb	r0, [r2, #1]
  554420:	e0211000 	eor	r1, r1, r0
  554424:	e5c21001 	strb	r1, [r2, #1]
  554428:	e5530001 	ldrb	r0, [r3, #-1]
  55442c:	e2422001 	sub	r2, r2, #1	; 0x1
  554430:	e0211000 	eor	r1, r1, r0
  554434:	e5431001 	strb	r1, [r3, #-1]
  554438:	e2833001 	add	r3, r3, #1	; 0x1
  55443c:	3afffff1 	bcc	554408 <_ZN13ScriptManager15loadScriptNamesEv+0x18c>
  554440:	e597a584 	ldr	sl, [r7, #1412]
  554444:	e1a05104 	lsl	r5, r4, #2
  554448:	e59db020 	ldr	fp, [sp, #32]
  55444c:	e08a6005 	add	r6, sl, r5
  554450:	e79a1104 	ldr	r1, [sl, r4, lsl #2]
  554454:	e37b0113 	cmn	fp, #-1073741820	; 0xc0000004
  554458:	e241300c 	sub	r3, r1, #12	; 0xc
  55445c:	e511200c 	ldr	r2, [r1, #-12]
  554460:	8a000066 	bhi	554600 <_ZN13ScriptManager15loadScriptNamesEv+0x384>
  554464:	e15b0002 	cmp	fp, r2
  554468:	9a000059 	bls	5545d4 <_ZN13ScriptManager15loadScriptNamesEv+0x358>
  55446c:	e05bb002 	subs	fp, fp, r2
  554470:	0a000023 	beq	554504 <_ZN13ScriptManager15loadScriptNamesEv+0x288>
  554474:	e30f0ffc 	movw	r0, #65532	; 0xfffc
  554478:	e3430fff 	movt	r0, #16383	; 0x3fff
  55447c:	e0620000 	rsb	r0, r2, r0
  554480:	e15b0000 	cmp	fp, r0
  554484:	8a000072 	bhi	554654 <_ZN13ScriptManager15loadScriptNamesEv+0x3d8>
  554488:	e5930004 	ldr	r0, [r3, #4]
  55448c:	e08b9002 	add	r9, fp, r2
  554490:	e1590000 	cmp	r9, r0
  554494:	8a000002 	bhi	5544a4 <_ZN13ScriptManager15loadScriptNamesEv+0x228>
  554498:	e5933008 	ldr	r3, [r3, #8]
  55449c:	e3530000 	cmp	r3, #0	; 0x0
  5544a0:	da000004 	ble	5544b8 <_ZN13ScriptManager15loadScriptNamesEv+0x23c>
  5544a4:	e1a01009 	mov	r1, r9
  5544a8:	e1a00006 	mov	r0, r6
  5544ac:	ebfaeef1 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  5544b0:	e79a1005 	ldr	r1, [sl, r5]
  5544b4:	e511200c 	ldr	r2, [r1, #-12]
  5544b8:	e35b0001 	cmp	fp, #1	; 0x1
  5544bc:	e0810002 	add	r0, r1, r2
  5544c0:	03a03000 	moveq	r3, #0	; 0x0
  5544c4:	07c13002 	strbeq	r3, [r1, r2]
  5544c8:	0a000002 	beq	5544d8 <_ZN13ScriptManager15loadScriptNamesEv+0x25c>
  5544cc:	e1a0200b 	mov	r2, fp
  5544d0:	e3a01000 	mov	r1, #0	; 0x0
  5544d4:	ebf871a5 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5544d8:	e79a3005 	ldr	r3, [sl, r5]
  5544dc:	e3a00000 	mov	r0, #0	; 0x0
  5544e0:	e243200c 	sub	r2, r3, #12	; 0xc
  5544e4:	e0821009 	add	r1, r2, r9
  5544e8:	e5820008 	str	r0, [r2, #8]
  5544ec:	e503900c 	str	r9, [r3, #-12]
  5544f0:	e5c1000c 	strb	r0, [r1, #12]
  5544f4:	e5973584 	ldr	r3, [r7, #1412]
  5544f8:	e0836005 	add	r6, r3, r5
  5544fc:	e7931005 	ldr	r1, [r3, r5]
  554500:	e241300c 	sub	r3, r1, #12	; 0xc
  554504:	e5932008 	ldr	r2, [r3, #8]
  554508:	e59d502c 	ldr	r5, [sp, #44]
  55450c:	e3520000 	cmp	r2, #0	; 0x0
  554510:	ba00000e 	blt	554550 <_ZN13ScriptManager15loadScriptNamesEv+0x2d4>
  554514:	e59d0008 	ldr	r0, [sp, #8]
  554518:	e1530000 	cmp	r3, r0
  55451c:	0a00000b 	beq	554550 <_ZN13ScriptManager15loadScriptNamesEv+0x2d4>
  554520:	e3520000 	cmp	r2, #0	; 0x0
  554524:	0a000006 	beq	554544 <_ZN13ScriptManager15loadScriptNamesEv+0x2c8>
  554528:	e3a01000 	mov	r1, #0	; 0x0
  55452c:	e1a00006 	mov	r0, r6
  554530:	e1a03001 	mov	r3, r1
  554534:	e1a02001 	mov	r2, r1
  554538:	ebfbfe90 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  55453c:	e5963000 	ldr	r3, [r6]
  554540:	e243300c 	sub	r3, r3, #12	; 0xc
  554544:	e3e01000 	mvn	r1, #0	; 0x0
  554548:	e5831008 	str	r1, [r3, #8]
  55454c:	e5961000 	ldr	r1, [r6]
  554550:	e59d2020 	ldr	r2, [sp, #32]
  554554:	e1a00005 	mov	r0, r5
  554558:	e2844001 	add	r4, r4, #1	; 0x1
  55455c:	e1a03fc2 	asr	r3, r2, #31
  554560:	ebf8ebae 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  554564:	e59d3028 	ldr	r3, [sp, #40]
  554568:	e1530004 	cmp	r3, r4
  55456c:	caffff98 	bgt	5543d4 <_ZN13ScriptManager15loadScriptNamesEv+0x158>
  554570:	e59d0000 	ldr	r0, [sp]
  554574:	e28d102c 	add	r1, sp, #44	; 0x2c
  554578:	e59d2014 	ldr	r2, [sp, #20]
  55457c:	e7903002 	ldr	r3, [r0, r2]
  554580:	e5933000 	ldr	r3, [r3]
  554584:	e1a00003 	mov	r0, r3
  554588:	e5933000 	ldr	r3, [r3]
  55458c:	e1a0e00f 	mov	lr, pc
  554590:	e593f014 	ldr	pc, [r3, #20]
  554594:	eaffff43 	b	5542a8 <_ZN13ScriptManager15loadScriptNamesEv+0x2c>
  554598:	e0866103 	add	r6, r6, r3, lsl #2
  55459c:	e1560004 	cmp	r6, r4
  5545a0:	058dc008 	streq	ip, [sp, #8]
  5545a4:	0a000008 	beq	5545cc <_ZN13ScriptManager15loadScriptNamesEv+0x350>
  5545a8:	e1a05006 	mov	r5, r6
  5545ac:	e1a0a00c 	mov	sl, ip
  5545b0:	e58dc008 	str	ip, [sp, #8]
  5545b4:	e4958004 	ldr	r8, [r5], #4
  5545b8:	e248800c 	sub	r8, r8, #12	; 0xc
  5545bc:	e158000a 	cmp	r8, sl
  5545c0:	1a00001a 	bne	554630 <_ZN13ScriptManager15loadScriptNamesEv+0x3b4>
  5545c4:	e1540005 	cmp	r4, r5
  5545c8:	1afffff9 	bne	5545b4 <_ZN13ScriptManager15loadScriptNamesEv+0x338>
  5545cc:	e5876588 	str	r6, [r7, #1416]
  5545d0:	eaffff6f 	b	554394 <_ZN13ScriptManager15loadScriptNamesEv+0x118>
  5545d4:	2affffca 	bcs	554504 <_ZN13ScriptManager15loadScriptNamesEv+0x288>
  5545d8:	e1a0100b 	mov	r1, fp
  5545dc:	e1a00006 	mov	r0, r6
  5545e0:	e3a03000 	mov	r3, #0	; 0x0
  5545e4:	e06b2002 	rsb	r2, fp, r2
  5545e8:	ebfbfe64 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5545ec:	e5973584 	ldr	r3, [r7, #1412]
  5545f0:	e0836005 	add	r6, r3, r5
  5545f4:	e7931005 	ldr	r1, [r3, r5]
  5545f8:	e241300c 	sub	r3, r1, #12	; 0xc
  5545fc:	eaffffc0 	b	554504 <_ZN13ScriptManager15loadScriptNamesEv+0x288>
  554600:	e59f0068 	ldr	r0, [pc, #104]	; 554670 <_ZN13ScriptManager15loadScriptNamesEv+0x3f4>
  554604:	e08f0000 	add	r0, pc, r0
  554608:	eb1b93c8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55460c:	e2840008 	add	r0, r4, #8	; 0x8
  554610:	e3e01000 	mvn	r1, #0	; 0x0
  554614:	eb1cbe31 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554618:	e3500000 	cmp	r0, #0	; 0x0
  55461c:	caffff61 	bgt	5543a8 <_ZN13ScriptManager15loadScriptNamesEv+0x12c>
  554620:	e1a00004 	mov	r0, r4
  554624:	e3a01000 	mov	r1, #0	; 0x0
  554628:	ebf8df54 	bl	38c380 <_Z10CustomFreePvi>
  55462c:	eaffff5d 	b	5543a8 <_ZN13ScriptManager15loadScriptNamesEv+0x12c>
  554630:	e2880008 	add	r0, r8, #8	; 0x8
  554634:	e3e01000 	mvn	r1, #0	; 0x0
  554638:	eb1cbe28 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55463c:	e3500000 	cmp	r0, #0	; 0x0
  554640:	caffffdf 	bgt	5545c4 <_ZN13ScriptManager15loadScriptNamesEv+0x348>
  554644:	e1a00008 	mov	r0, r8
  554648:	e3a01000 	mov	r1, #0	; 0x0
  55464c:	ebf8df4b 	bl	38c380 <_Z10CustomFreePvi>
  554650:	eaffffdb 	b	5545c4 <_ZN13ScriptManager15loadScriptNamesEv+0x348>
  554654:	e59f0018 	ldr	r0, [pc, #24]	; 554674 <_ZN13ScriptManager15loadScriptNamesEv+0x3f8>
  554658:	e08f0000 	add	r0, pc, r0
  55465c:	eb1b93b3 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  554660:	00931214 	.word	0x00931214
  554664:	00000dcc 	.word	0x00000dcc
  554668:	007f7a88 	.word	0x007f7a88
  55466c:	000041b8 	.word	0x000041b8
  554670:	007da0c8 	.word	0x007da0c8
  554674:	007d8758 	.word	0x007d8758
