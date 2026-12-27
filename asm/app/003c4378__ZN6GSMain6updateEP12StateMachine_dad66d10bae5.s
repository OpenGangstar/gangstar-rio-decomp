/* _ZN6GSMain6updateEP12StateMachine
 * GSMain::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5422
 * Address: 0x003c4378  Size: 0x22d0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5422
 * Status: analysis listing
 */

003c4378 <_ZN6GSMain6updateEP12StateMachine>:
  3c4378:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c437c:	ed2d8b02 	vstmdb	sp!, {d8}
  3c4380:	e5903008 	ldr	r3, [r0, #8]
  3c4384:	e59f4288 	ldr	r4, [pc, #648]	; 3c4614 <_ZN6GSMain6updateEP12StateMachine+0x29c>
  3c4388:	e24ddd17 	sub	sp, sp, #1472	; 0x5c0
  3c438c:	e24dd004 	sub	sp, sp, #4	; 0x4
  3c4390:	e1a05000 	mov	r5, r0
  3c4394:	e5d320b5 	ldrb	r2, [r3, #181]
  3c4398:	e08f4004 	add	r4, pc, r4
  3c439c:	e1a07001 	mov	r7, r1
  3c43a0:	e3520000 	cmp	r2, #0	; 0x0
  3c43a4:	0a000040 	beq	3c44ac <_ZN6GSMain6updateEP12StateMachine+0x134>
  3c43a8:	e59f6268 	ldr	r6, [pc, #616]	; 3c4618 <_ZN6GSMain6updateEP12StateMachine+0x2a0>
  3c43ac:	e3072b20 	movw	r2, #31520	; 0x7b20
  3c43b0:	e3402001 	movt	r2, #1	; 0x1
  3c43b4:	e7941006 	ldr	r1, [r4, r6]
  3c43b8:	e5911000 	ldr	r1, [r1]
  3c43bc:	e7d12002 	ldrb	r2, [r1, r2]
  3c43c0:	e3520000 	cmp	r2, #0	; 0x0
  3c43c4:	0a000007 	beq	3c43e8 <_ZN6GSMain6updateEP12StateMachine+0x70>
  3c43c8:	e5d0200d 	ldrb	r2, [r0, #13]
  3c43cc:	e3520000 	cmp	r2, #0	; 0x0
  3c43d0:	0a000079 	beq	3c45bc <_ZN6GSMain6updateEP12StateMachine+0x244>
  3c43d4:	e3073af9 	movw	r3, #31481	; 0x7af9
  3c43d8:	e3403001 	movt	r3, #1	; 0x1
  3c43dc:	e7d13003 	ldrb	r3, [r1, r3]
  3c43e0:	e3530000 	cmp	r3, #0	; 0x0
  3c43e4:	1a000054 	bne	3c453c <_ZN6GSMain6updateEP12StateMachine+0x1c4>
  3c43e8:	eb00c689 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  3c43ec:	e5d03014 	ldrb	r3, [r0, #20]
  3c43f0:	e3530000 	cmp	r3, #0	; 0x0
  3c43f4:	1a000046 	bne	3c4514 <_ZN6GSMain6updateEP12StateMachine+0x19c>
  3c43f8:	e5952008 	ldr	r2, [r5, #8]
  3c43fc:	e1a03002 	mov	r3, r2
  3c4400:	e5d210b5 	ldrb	r1, [r2, #181]
  3c4404:	e3510000 	cmp	r1, #0	; 0x0
  3c4408:	0a000027 	beq	3c44ac <_ZN6GSMain6updateEP12StateMachine+0x134>
  3c440c:	e59f3208 	ldr	r3, [pc, #520]	; 3c461c <_ZN6GSMain6updateEP12StateMachine+0x2a4>
  3c4410:	e7946003 	ldr	r6, [r4, r3]
  3c4414:	e5d63000 	ldrb	r3, [r6]
  3c4418:	e3530000 	cmp	r3, #0	; 0x0
  3c441c:	0a000007 	beq	3c4440 <_ZN6GSMain6updateEP12StateMachine+0xc8>
  3c4420:	e59f11f0 	ldr	r1, [pc, #496]	; 3c4618 <_ZN6GSMain6updateEP12StateMachine+0x2a0>
  3c4424:	e3073b20 	movw	r3, #31520	; 0x7b20
  3c4428:	e3403001 	movt	r3, #1	; 0x1
  3c442c:	e7941001 	ldr	r1, [r4, r1]
  3c4430:	e5911000 	ldr	r1, [r1]
  3c4434:	e7d13003 	ldrb	r3, [r1, r3]
  3c4438:	e3530000 	cmp	r3, #0	; 0x0
  3c443c:	0a000047 	beq	3c4560 <_ZN6GSMain6updateEP12StateMachine+0x1e8>
  3c4440:	e5d5600e 	ldrb	r6, [r5, #14]
  3c4444:	e3560000 	cmp	r6, #0	; 0x0
  3c4448:	11a03002 	movne	r3, r2
  3c444c:	1a000016 	bne	3c44ac <_ZN6GSMain6updateEP12StateMachine+0x134>
  3c4450:	e28d8e56 	add	r8, sp, #1376	; 0x560
  3c4454:	e288800c 	add	r8, r8, #12	; 0xc
  3c4458:	e1a00008 	mov	r0, r8
  3c445c:	eb02456f 	bl	455a20 <_ZN11PreferencesC1Ev>
  3c4460:	e1a01006 	mov	r1, r6
  3c4464:	e1a00008 	mov	r0, r8
  3c4468:	eb0246e3 	bl	455ffc <_ZN11Preferences12LoadAndApplyEb>
  3c446c:	e59f31ac 	ldr	r3, [pc, #428]	; 3c4620 <_ZN6GSMain6updateEP12StateMachine+0x2a8>
  3c4470:	e3a02001 	mov	r2, #1	; 0x1
  3c4474:	e5c5200e 	strb	r2, [r5, #14]
  3c4478:	e7943003 	ldr	r3, [r4, r3]
  3c447c:	e5d31000 	ldrb	r1, [r3]
  3c4480:	e3510000 	cmp	r1, #0	; 0x0
  3c4484:	0a00002e 	beq	3c4544 <_ZN6GSMain6updateEP12StateMachine+0x1cc>
  3c4488:	e59f2194 	ldr	r2, [pc, #404]	; 3c4624 <_ZN6GSMain6updateEP12StateMachine+0x2ac>
  3c448c:	e7943002 	ldr	r3, [r4, r2]
  3c4490:	e58d2014 	str	r2, [sp, #20]
  3c4494:	e5d33000 	ldrb	r3, [r3]
  3c4498:	e3530000 	cmp	r3, #0	; 0x0
  3c449c:	1a000068 	bne	3c4644 <_ZN6GSMain6updateEP12StateMachine+0x2cc>
  3c44a0:	e1a00008 	mov	r0, r8
  3c44a4:	eb024577 	bl	455a88 <_ZN11PreferencesD1Ev>
  3c44a8:	e5953008 	ldr	r3, [r5, #8]
  3c44ac:	e5d320b4 	ldrb	r2, [r3, #180]
  3c44b0:	e3520000 	cmp	r2, #0	; 0x0
  3c44b4:	0a00000b 	beq	3c44e8 <_ZN6GSMain6updateEP12StateMachine+0x170>
  3c44b8:	e5953004 	ldr	r3, [r5, #4]
  3c44bc:	e3530000 	cmp	r3, #0	; 0x0
  3c44c0:	0a000004 	beq	3c44d8 <_ZN6GSMain6updateEP12StateMachine+0x160>
  3c44c4:	e1a00003 	mov	r0, r3
  3c44c8:	e1a01005 	mov	r1, r5
  3c44cc:	e5933000 	ldr	r3, [r3]
  3c44d0:	e1a0e00f 	mov	lr, pc
  3c44d4:	e593f008 	ldr	pc, [r3, #8]
  3c44d8:	e28ddf71 	add	sp, sp, #452	; 0x1c4
  3c44dc:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3c44e0:	ecbd8b02 	vldmia	sp!, {d8}
  3c44e4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c44e8:	e5934010 	ldr	r4, [r3, #16]
  3c44ec:	e1a00007 	mov	r0, r7
  3c44f0:	e5943000 	ldr	r3, [r4]
  3c44f4:	e5936008 	ldr	r6, [r3, #8]
  3c44f8:	ebff87e4 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c44fc:	ec410b15 	vmov	d5, r0, r1
  3c4500:	eefd7bc5 	ftosizd	s15, d5
  3c4504:	e1a00004 	mov	r0, r4
  3c4508:	ee171a90 	fmrs	r1, s15
  3c450c:	e12fff36 	blx	r6
  3c4510:	eaffffe8 	b	3c44b8 <_ZN6GSMain6updateEP12StateMachine+0x140>
  3c4514:	e5d5300d 	ldrb	r3, [r5, #13]
  3c4518:	e3530000 	cmp	r3, #0	; 0x0
  3c451c:	0a000031 	beq	3c45e8 <_ZN6GSMain6updateEP12StateMachine+0x270>
  3c4520:	e7942006 	ldr	r2, [r4, r6]
  3c4524:	e3073af9 	movw	r3, #31481	; 0x7af9
  3c4528:	e3403001 	movt	r3, #1	; 0x1
  3c452c:	e5922000 	ldr	r2, [r2]
  3c4530:	e7d23003 	ldrb	r3, [r2, r3]
  3c4534:	e3530000 	cmp	r3, #0	; 0x0
  3c4538:	0affffae 	beq	3c43f8 <_ZN6GSMain6updateEP12StateMachine+0x80>
  3c453c:	e3a00001 	mov	r0, #1	; 0x1
  3c4540:	ebfeb004 	bl	370558 <_ZN3glf11GlobalsBaseD1Ev-0xff0>
  3c4544:	e5c32000 	strb	r2, [r3]
  3c4548:	e59f30d8 	ldr	r3, [pc, #216]	; 3c4628 <_ZN6GSMain6updateEP12StateMachine+0x2b0>
  3c454c:	e7943003 	ldr	r3, [r4, r3]
  3c4550:	e5932000 	ldr	r2, [r3]
  3c4554:	e2822001 	add	r2, r2, #1	; 0x1
  3c4558:	e5832000 	str	r2, [r3]
  3c455c:	eaffffc9 	b	3c4488 <_ZN6GSMain6updateEP12StateMachine+0x110>
  3c4560:	e5d5300d 	ldrb	r3, [r5, #13]
  3c4564:	e3530000 	cmp	r3, #0	; 0x0
  3c4568:	1affffb4 	bne	3c4440 <_ZN6GSMain6updateEP12StateMachine+0xc8>
  3c456c:	ebff3126 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c4570:	e5900010 	ldr	r0, [r0, #16]
  3c4574:	e3500000 	cmp	r0, #0	; 0x0
  3c4578:	0a000009 	beq	3c45a4 <_ZN6GSMain6updateEP12StateMachine+0x22c>
  3c457c:	e59f30a8 	ldr	r3, [pc, #168]	; 3c462c <_ZN6GSMain6updateEP12StateMachine+0x2b4>
  3c4580:	e7943003 	ldr	r3, [r4, r3]
  3c4584:	e5d33000 	ldrb	r3, [r3]
  3c4588:	e3530000 	cmp	r3, #0	; 0x0
  3c458c:	0a000004 	beq	3c45a4 <_ZN6GSMain6updateEP12StateMachine+0x22c>
  3c4590:	e59f3098 	ldr	r3, [pc, #152]	; 3c4630 <_ZN6GSMain6updateEP12StateMachine+0x2b8>
  3c4594:	e7948003 	ldr	r8, [r4, r3]
  3c4598:	e5d8a000 	ldrb	sl, [r8]
  3c459c:	e35a0000 	cmp	sl, #0	; 0x0
  3c45a0:	0a00075c 	beq	3c6318 <_ZN6GSMain6updateEP12StateMachine+0x1fa0>
  3c45a4:	e5952008 	ldr	r2, [r5, #8]
  3c45a8:	e1a03002 	mov	r3, r2
  3c45ac:	e5d210b5 	ldrb	r1, [r2, #181]
  3c45b0:	e3510000 	cmp	r1, #0	; 0x0
  3c45b4:	1affffa1 	bne	3c4440 <_ZN6GSMain6updateEP12StateMachine+0xc8>
  3c45b8:	eaffffbb 	b	3c44ac <_ZN6GSMain6updateEP12StateMachine+0x134>
  3c45bc:	e3a02001 	mov	r2, #1	; 0x1
  3c45c0:	e3041007 	movw	r1, #16391	; 0x4007
  3c45c4:	e5c0200c 	strb	r2, [r0, #12]
  3c45c8:	e5c0200d 	strb	r2, [r0, #13]
  3c45cc:	e5930010 	ldr	r0, [r3, #16]
  3c45d0:	eb07eee6 	bl	5c0170 <_ZN14MainMenuLayout9showAlertEi>
  3c45d4:	e5953008 	ldr	r3, [r5, #8]
  3c45d8:	e5d320b5 	ldrb	r2, [r3, #181]
  3c45dc:	e3520000 	cmp	r2, #0	; 0x0
  3c45e0:	0affffb1 	beq	3c44ac <_ZN6GSMain6updateEP12StateMachine+0x134>
  3c45e4:	eaffff7f 	b	3c43e8 <_ZN6GSMain6updateEP12StateMachine+0x70>
  3c45e8:	e5952008 	ldr	r2, [r5, #8]
  3c45ec:	e3a03001 	mov	r3, #1	; 0x1
  3c45f0:	e3041005 	movw	r1, #16389	; 0x4005
  3c45f4:	e5c5300c 	strb	r3, [r5, #12]
  3c45f8:	e5c5300d 	strb	r3, [r5, #13]
  3c45fc:	e5920010 	ldr	r0, [r2, #16]
  3c4600:	eb07eeda 	bl	5c0170 <_ZN14MainMenuLayout9showAlertEi>
  3c4604:	e5952008 	ldr	r2, [r5, #8]
  3c4608:	e1a03002 	mov	r3, r2
  3c460c:	e5d210b5 	ldrb	r1, [r2, #181]
  3c4610:	eaffff7b 	b	3c4404 <_ZN6GSMain6updateEP12StateMachine+0x8c>
  3c4614:	00ac110c 	.word	0x00ac110c
  3c4618:	000047e0 	.word	0x000047e0
  3c461c:	00001df8 	.word	0x00001df8
  3c4620:	00000fdc 	.word	0x00000fdc
  3c4624:	000030d0 	.word	0x000030d0
  3c4628:	00000a78 	.word	0x00000a78
  3c462c:	0000469c 	.word	0x0000469c
  3c4630:	00004748 	.word	0x00004748
  3c4634:	00002c18 	.word	0x00002c18
  3c4638:	00001440 	.word	0x00001440
  3c463c:	00003ea4 	.word	0x00003ea4
  3c4640:	00002cb4 	.word	0x00002cb4
  3c4644:	ebff314c 	bl	390b7c <_ZN8Tracking11getInstanceEv>
  3c4648:	e51f601c 	ldr	r6, [pc, #-28]	; 3c4634 <_ZN6GSMain6updateEP12StateMachine+0x2bc>
  3c464c:	eb0263a6 	bl	45d4ec <_ZN8Tracking12loadAndApplyEv>
  3c4650:	ebff194a 	bl	38ab80 <_ZN11Application7getTimeEv>
  3c4654:	e51f2024 	ldr	r2, [pc, #-36]	; 3c4638 <_ZN6GSMain6updateEP12StateMachine+0x2c0>
  3c4658:	e7943006 	ldr	r3, [r4, r6]
  3c465c:	e7942002 	ldr	r2, [r4, r2]
  3c4660:	e5931000 	ldr	r1, [r3]
  3c4664:	e2811001 	add	r1, r1, #1	; 0x1
  3c4668:	e5831000 	str	r1, [r3]
  3c466c:	ee050a10 	fmsr	s10, r0
  3c4670:	eeb87b45 	fuitod	d7, s10
  3c4674:	ed827b00 	vstr	d7, [r2]
  3c4678:	ebff1940 	bl	38ab80 <_ZN11Application7getTimeEv>
  3c467c:	e51f3048 	ldr	r3, [pc, #-72]	; 3c463c <_ZN6GSMain6updateEP12StateMachine+0x2c4>
  3c4680:	e7943003 	ldr	r3, [r4, r3]
  3c4684:	ed937b00 	vldr	d7, [r3]
  3c4688:	ee050a90 	fmsr	s11, r0
  3c468c:	eeb88b65 	fuitod	d8, s11
  3c4690:	eeb48bc7 	fcmped	d8, d7
  3c4694:	eef1fa10 	fmstat
  3c4698:	ce388b47 	fsubdgt	d8, d8, d7
  3c469c:	da00039a 	ble	3c550c <_ZN6GSMain6updateEP12StateMachine+0x1194>
  3c46a0:	e51f2068 	ldr	r2, [pc, #-104]	; 3c4640 <_ZN6GSMain6updateEP12StateMachine+0x2c8>
  3c46a4:	e28dae12 	add	sl, sp, #288	; 0x120
  3c46a8:	e24a000c 	sub	r0, sl, #12	; 0xc
  3c46ac:	e58d201c 	str	r2, [sp, #28]
  3c46b0:	eb060de1 	bl	547e3c <_Z18RetrieveDeviceInfov>
  3c46b4:	e59db01c 	ldr	fp, [sp, #28]
  3c46b8:	e794300b 	ldr	r3, [r4, fp]
  3c46bc:	e5d33000 	ldrb	r3, [r3]
  3c46c0:	e3530000 	cmp	r3, #0	; 0x0
  3c46c4:	1a0003b1 	bne	3c5590 <_ZN6GSMain6updateEP12StateMachine+0x1218>
  3c46c8:	e7943006 	ldr	r3, [r4, r6]
  3c46cc:	e5933000 	ldr	r3, [r3]
  3c46d0:	e3530001 	cmp	r3, #1	; 0x1
  3c46d4:	0a00076d 	beq	3c6490 <_ZN6GSMain6updateEP12StateMachine+0x2118>
  3c46d8:	ed9f7bf4 	vldr	d7, [pc, #976]	; 3c4ab0 <_ZN6GSMain6updateEP12StateMachine+0x738>
  3c46dc:	ee886b07 	fdivd	d6, d8, d7
  3c46e0:	eeb67b00 	fconstd	d7, #96
  3c46e4:	ee365b07 	faddd	d5, d6, d7
  3c46e8:	ec510b15 	vmov	r0, r1, d5
  3c46ec:	ebfeb2ba 	bl	3711dc <_ZN3glf11GlobalsBaseD1Ev-0x36c>
  3c46f0:	e1cd04f8 	strd	r0, [sp, #72]
  3c46f4:	eb21b149 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3c46f8:	e28d3e59 	add	r3, sp, #1424	; 0x590
  3c46fc:	e2833004 	add	r3, r3, #4	; 0x4
  3c4700:	e58d301c 	str	r3, [sp, #28]
  3c4704:	e59f33b4 	ldr	r3, [pc, #948]	; 3c4ac0 <_ZN6GSMain6updateEP12StateMachine+0x748>
  3c4708:	e28dc060 	add	ip, sp, #96	; 0x60
  3c470c:	ed9f7be9 	vldr	d7, [pc, #932]	; 3c4ab8 <_ZN6GSMain6updateEP12StateMachine+0x740>
  3c4710:	e28dbd16 	add	fp, sp, #1408	; 0x580
  3c4714:	e24c2008 	sub	r2, ip, #8	; 0x8
  3c4718:	e58dc020 	str	ip, [sp, #32]
  3c471c:	e7943003 	ldr	r3, [r4, r3]
  3c4720:	e28bb00c 	add	fp, fp, #12	; 0xc
  3c4724:	e58d2030 	str	r2, [sp, #48]
  3c4728:	e58db028 	str	fp, [sp, #40]
  3c472c:	ed936b00 	vldr	d6, [r3]
  3c4730:	ee866b07 	fdivd	d6, d6, d7
  3c4734:	e1a09000 	mov	r9, r0
  3c4738:	eeb67b00 	fconstd	d7, #96
  3c473c:	ee365b07 	faddd	d5, d6, d7
  3c4740:	ec510b15 	vmov	r0, r1, d5
  3c4744:	ebfeb2a4 	bl	3711dc <_ZN3glf11GlobalsBaseD1Ev-0x36c>
  3c4748:	e59f3374 	ldr	r3, [pc, #884]	; 3c4ac4 <_ZN6GSMain6updateEP12StateMachine+0x74c>
  3c474c:	e7942003 	ldr	r2, [r4, r3]
  3c4750:	e59f3370 	ldr	r3, [pc, #880]	; 3c4ac8 <_ZN6GSMain6updateEP12StateMachine+0x750>
  3c4754:	e5922000 	ldr	r2, [r2]
  3c4758:	e7943003 	ldr	r3, [r4, r3]
  3c475c:	e58d203c 	str	r2, [sp, #60]
  3c4760:	e5933000 	ldr	r3, [r3]
  3c4764:	e58d3038 	str	r3, [sp, #56]
  3c4768:	e1cd04f0 	strd	r0, [sp, #64]
  3c476c:	e24a1004 	sub	r1, sl, #4	; 0x4
  3c4770:	e59d001c 	ldr	r0, [sp, #28]
  3c4774:	eb22ab90 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  3c4778:	e7943006 	ldr	r3, [r4, r6]
  3c477c:	e59d101c 	ldr	r1, [sp, #28]
  3c4780:	e59d0028 	ldr	r0, [sp, #40]
  3c4784:	e5933000 	ldr	r3, [r3]
  3c4788:	e58d3034 	str	r3, [sp, #52]
  3c478c:	eb22ab8a 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  3c4790:	e59d0030 	ldr	r0, [sp, #48]
  3c4794:	e30233d3 	movw	r3, #9171	; 0x23d3
  3c4798:	e58d3580 	str	r3, [sp, #1408]
  3c479c:	eb01571e 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3c47a0:	e599305c 	ldr	r3, [r9, #92]
  3c47a4:	e289c058 	add	ip, r9, #88	; 0x58
  3c47a8:	e1a0000c 	mov	r0, ip
  3c47ac:	e3530000 	cmp	r3, #0	; 0x0
  3c47b0:	0a000007 	beq	3c47d4 <_ZN6GSMain6updateEP12StateMachine+0x45c>
  3c47b4:	e59d1580 	ldr	r1, [sp, #1408]
  3c47b8:	e5932010 	ldr	r2, [r3, #16]
  3c47bc:	e1520001 	cmp	r2, r1
  3c47c0:	a1a00003 	movge	r0, r3
  3c47c4:	b593300c 	ldrlt	r3, [r3, #12]
  3c47c8:	a5933008 	ldrge	r3, [r3, #8]
  3c47cc:	e3530000 	cmp	r3, #0	; 0x0
  3c47d0:	1afffff8 	bne	3c47b8 <_ZN6GSMain6updateEP12StateMachine+0x440>
  3c47d4:	e15c0000 	cmp	ip, r0
  3c47d8:	0a000003 	beq	3c47ec <_ZN6GSMain6updateEP12StateMachine+0x474>
  3c47dc:	e5903010 	ldr	r3, [r0, #16]
  3c47e0:	e59d2580 	ldr	r2, [sp, #1408]
  3c47e4:	e1520003 	cmp	r2, r3
  3c47e8:	aa000000 	bge	3c47f0 <_ZN6GSMain6updateEP12StateMachine+0x478>
  3c47ec:	e1a0000c 	mov	r0, ip
  3c47f0:	e15c0000 	cmp	ip, r0
  3c47f4:	0a000718 	beq	3c645c <_ZN6GSMain6updateEP12StateMachine+0x20e4>
  3c47f8:	e28d1d16 	add	r1, sp, #1408	; 0x580
  3c47fc:	e2890054 	add	r0, r9, #84	; 0x54
  3c4800:	eb0102d8 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  3c4804:	e28dafba 	add	sl, sp, #744	; 0x2e8
  3c4808:	e28d2fce 	add	r2, sp, #824	; 0x338
  3c480c:	e28dcfb6 	add	ip, sp, #728	; 0x2d8
  3c4810:	e58d2018 	str	r2, [sp, #24]
  3c4814:	e28d3fbe 	add	r3, sp, #760	; 0x2f8
  3c4818:	e58dc024 	str	ip, [sp, #36]
  3c481c:	e3a01007 	mov	r1, #7	; 0x7
  3c4820:	e58d3010 	str	r3, [sp, #16]
  3c4824:	e28dbfc2 	add	fp, sp, #776	; 0x308
  3c4828:	e58da00c 	str	sl, [sp, #12]
  3c482c:	e28dafca 	add	sl, sp, #808	; 0x328
  3c4830:	e5900000 	ldr	r0, [r0]
  3c4834:	e58d002c 	str	r0, [sp, #44]
  3c4838:	e1a00002 	mov	r0, r2
  3c483c:	eb1b64ff 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c4840:	e59f1284 	ldr	r1, [pc, #644]	; 3c4acc <_ZN6GSMain6updateEP12StateMachine+0x754>
  3c4844:	e59d0018 	ldr	r0, [sp, #24]
  3c4848:	e08f1001 	add	r1, pc, r1
  3c484c:	e59d602c 	ldr	r6, [sp, #44]
  3c4850:	eb1b6d97 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4854:	e59d1580 	ldr	r1, [sp, #1408]
  3c4858:	e1a03000 	mov	r3, r0
  3c485c:	e1a0000b 	mov	r0, fp
  3c4860:	e58d3004 	str	r3, [sp, #4]
  3c4864:	eb1b6529 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4868:	e59d3004 	ldr	r3, [sp, #4]
  3c486c:	e1a0100b 	mov	r1, fp
  3c4870:	e1a00003 	mov	r0, r3
  3c4874:	eb1b6923 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4878:	e1a0000b 	mov	r0, fp
  3c487c:	eb1b6870 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4880:	e59f1248 	ldr	r1, [pc, #584]	; 3c4ad0 <_ZN6GSMain6updateEP12StateMachine+0x758>
  3c4884:	e59d0018 	ldr	r0, [sp, #24]
  3c4888:	e08f1001 	add	r1, pc, r1
  3c488c:	eb1b6d88 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4890:	e59f123c 	ldr	r1, [pc, #572]	; 3c4ad4 <_ZN6GSMain6updateEP12StateMachine+0x75c>
  3c4894:	e08f1001 	add	r1, pc, r1
  3c4898:	e1a0b000 	mov	fp, r0
  3c489c:	e59d0010 	ldr	r0, [sp, #16]
  3c48a0:	eb1b656e 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3c48a4:	e59d1010 	ldr	r1, [sp, #16]
  3c48a8:	e1a0000b 	mov	r0, fp
  3c48ac:	eb1b6915 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c48b0:	e59d0010 	ldr	r0, [sp, #16]
  3c48b4:	eb1b6862 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c48b8:	e59f1218 	ldr	r1, [pc, #536]	; 3c4ad8 <_ZN6GSMain6updateEP12StateMachine+0x760>
  3c48bc:	e59d0018 	ldr	r0, [sp, #24]
  3c48c0:	e08f1001 	add	r1, pc, r1
  3c48c4:	eb1b6d7a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c48c8:	e59f120c 	ldr	r1, [pc, #524]	; 3c4adc <_ZN6GSMain6updateEP12StateMachine+0x764>
  3c48cc:	e08f1001 	add	r1, pc, r1
  3c48d0:	e1a0b000 	mov	fp, r0
  3c48d4:	e59d000c 	ldr	r0, [sp, #12]
  3c48d8:	eb1b6560 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3c48dc:	e59d100c 	ldr	r1, [sp, #12]
  3c48e0:	e1a0000b 	mov	r0, fp
  3c48e4:	eb1b6907 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c48e8:	e59d000c 	ldr	r0, [sp, #12]
  3c48ec:	eb1b6854 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c48f0:	e3a01007 	mov	r1, #7	; 0x7
  3c48f4:	e1a0000a 	mov	r0, sl
  3c48f8:	eb1b64d0 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c48fc:	e59f11dc 	ldr	r1, [pc, #476]	; 3c4ae0 <_ZN6GSMain6updateEP12StateMachine+0x768>
  3c4900:	e1a0000a 	mov	r0, sl
  3c4904:	e08f1001 	add	r1, pc, r1
  3c4908:	eb1b6d69 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c490c:	e2891098 	add	r1, r9, #152	; 0x98
  3c4910:	e1a0b000 	mov	fp, r0
  3c4914:	e59d0024 	ldr	r0, [sp, #36]
  3c4918:	eb1b662a 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  3c491c:	e1a0000b 	mov	r0, fp
  3c4920:	e59d1024 	ldr	r1, [sp, #36]
  3c4924:	eb1b68f7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4928:	e59d0024 	ldr	r0, [sp, #36]
  3c492c:	eb1b6844 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4930:	e5b6b01c 	ldr	fp, [r6, #28]!
  3c4934:	e15b0006 	cmp	fp, r6
  3c4938:	0a00002b 	beq	3c49ec <_ZN6GSMain6updateEP12StateMachine+0x674>
  3c493c:	e59b3008 	ldr	r3, [fp, #8]
  3c4940:	e3530000 	cmp	r3, #0	; 0x0
  3c4944:	0a00000f 	beq	3c4988 <_ZN6GSMain6updateEP12StateMachine+0x610>
  3c4948:	e5931004 	ldr	r1, [r3, #4]
  3c494c:	e1a0000a 	mov	r0, sl
  3c4950:	e28d2fb2 	add	r2, sp, #712	; 0x2c8
  3c4954:	e58d2010 	str	r2, [sp, #16]
  3c4958:	eb1b6d55 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c495c:	e1cd24d0 	ldrd	r2, [sp, #64]
  3c4960:	e1a01000 	mov	r1, r0
  3c4964:	e59d0010 	ldr	r0, [sp, #16]
  3c4968:	e58d1008 	str	r1, [sp, #8]
  3c496c:	eb1b64ff 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  3c4970:	e59d1008 	ldr	r1, [sp, #8]
  3c4974:	e1a00001 	mov	r0, r1
  3c4978:	e59d1010 	ldr	r1, [sp, #16]
  3c497c:	eb1b68e1 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4980:	e59d0010 	ldr	r0, [sp, #16]
  3c4984:	eb1b682e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4988:	e15b0006 	cmp	fp, r6
  3c498c:	0a000016 	beq	3c49ec <_ZN6GSMain6updateEP12StateMachine+0x674>
  3c4990:	e59bb000 	ldr	fp, [fp]
  3c4994:	e156000b 	cmp	r6, fp
  3c4998:	01a0b006 	moveq	fp, r6
  3c499c:	0a000012 	beq	3c49ec <_ZN6GSMain6updateEP12StateMachine+0x674>
  3c49a0:	e59b3008 	ldr	r3, [fp, #8]
  3c49a4:	e3530000 	cmp	r3, #0	; 0x0
  3c49a8:	0a00000f 	beq	3c49ec <_ZN6GSMain6updateEP12StateMachine+0x674>
  3c49ac:	e5931004 	ldr	r1, [r3, #4]
  3c49b0:	e1a0000a 	mov	r0, sl
  3c49b4:	e28d3fae 	add	r3, sp, #696	; 0x2b8
  3c49b8:	e58d3010 	str	r3, [sp, #16]
  3c49bc:	eb1b6d3c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c49c0:	e59d103c 	ldr	r1, [sp, #60]
  3c49c4:	e1a03000 	mov	r3, r0
  3c49c8:	e59d0010 	ldr	r0, [sp, #16]
  3c49cc:	e58d3004 	str	r3, [sp, #4]
  3c49d0:	eb1b64da 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  3c49d4:	e59d3004 	ldr	r3, [sp, #4]
  3c49d8:	e59d1010 	ldr	r1, [sp, #16]
  3c49dc:	e1a00003 	mov	r0, r3
  3c49e0:	eb1b68c8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c49e4:	e59d0010 	ldr	r0, [sp, #16]
  3c49e8:	eb1b6815 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c49ec:	e156000b 	cmp	r6, fp
  3c49f0:	0a00065d 	beq	3c636c <_ZN6GSMain6updateEP12StateMachine+0x1ff4>
  3c49f4:	e59bb000 	ldr	fp, [fp]
  3c49f8:	e156000b 	cmp	r6, fp
  3c49fc:	0a00065a 	beq	3c636c <_ZN6GSMain6updateEP12StateMachine+0x1ff4>
  3c4a00:	e59b3008 	ldr	r3, [fp, #8]
  3c4a04:	e3530000 	cmp	r3, #0	; 0x0
  3c4a08:	0a00000f 	beq	3c4a4c <_ZN6GSMain6updateEP12StateMachine+0x6d4>
  3c4a0c:	e5931004 	ldr	r1, [r3, #4]
  3c4a10:	e1a0000a 	mov	r0, sl
  3c4a14:	e28dcfaa 	add	ip, sp, #680	; 0x2a8
  3c4a18:	e58dc010 	str	ip, [sp, #16]
  3c4a1c:	eb1b6d24 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4a20:	e59d1038 	ldr	r1, [sp, #56]
  3c4a24:	e1a03000 	mov	r3, r0
  3c4a28:	e59d0010 	ldr	r0, [sp, #16]
  3c4a2c:	e58d3004 	str	r3, [sp, #4]
  3c4a30:	eb1b64c2 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  3c4a34:	e59d3004 	ldr	r3, [sp, #4]
  3c4a38:	e59d1010 	ldr	r1, [sp, #16]
  3c4a3c:	e1a00003 	mov	r0, r3
  3c4a40:	eb1b68b0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4a44:	e59d0010 	ldr	r0, [sp, #16]
  3c4a48:	eb1b67fd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4a4c:	e156000b 	cmp	r6, fp
  3c4a50:	0a00067f 	beq	3c6454 <_ZN6GSMain6updateEP12StateMachine+0x20dc>
  3c4a54:	e59bb000 	ldr	fp, [fp]
  3c4a58:	e156000b 	cmp	r6, fp
  3c4a5c:	0a00067c 	beq	3c6454 <_ZN6GSMain6updateEP12StateMachine+0x20dc>
  3c4a60:	e59b3008 	ldr	r3, [fp, #8]
  3c4a64:	e3530000 	cmp	r3, #0	; 0x0
  3c4a68:	0a00002a 	beq	3c4b18 <_ZN6GSMain6updateEP12StateMachine+0x7a0>
  3c4a6c:	e5931004 	ldr	r1, [r3, #4]
  3c4a70:	e1a0000a 	mov	r0, sl
  3c4a74:	e28d2fa6 	add	r2, sp, #664	; 0x298
  3c4a78:	e58d2010 	str	r2, [sp, #16]
  3c4a7c:	eb1b6d0c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4a80:	e1cd24d8 	ldrd	r2, [sp, #72]
  3c4a84:	e1a01000 	mov	r1, r0
  3c4a88:	e59d0010 	ldr	r0, [sp, #16]
  3c4a8c:	e58d1008 	str	r1, [sp, #8]
  3c4a90:	eb1b64b6 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  3c4a94:	e59d1008 	ldr	r1, [sp, #8]
  3c4a98:	e1a00001 	mov	r0, r1
  3c4a9c:	e59d1010 	ldr	r1, [sp, #16]
  3c4aa0:	eb1b6898 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4aa4:	e59d0010 	ldr	r0, [sp, #16]
  3c4aa8:	eb1b67e5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4aac:	ea000019 	b	3c4b18 <_ZN6GSMain6updateEP12StateMachine+0x7a0>
  3c4ab0:	00000000 	.word	0x00000000
  3c4ab4:	40ed4c00 	.word	0x40ed4c00
  3c4ab8:	00000000 	.word	0x00000000
  3c4abc:	408f4000 	.word	0x408f4000
  3c4ac0:	0000220c 	.word	0x0000220c
  3c4ac4:	000036dc 	.word	0x000036dc
  3c4ac8:	00001304 	.word	0x00001304
  3c4acc:	009ee7b0 	.word	0x009ee7b0
  3c4ad0:	009a05ec 	.word	0x009a05ec
  3c4ad4:	00965a98 	.word	0x00965a98
  3c4ad8:	00965a7c 	.word	0x00965a7c
  3c4adc:	00965a78 	.word	0x00965a78
  3c4ae0:	009cbe3c 	.word	0x009cbe3c
  3c4ae4:	009d8e8c 	.word	0x009d8e8c
  3c4ae8:	00004b4c 	.word	0x00004b4c
  3c4aec:	009651fc 	.word	0x009651fc
  3c4af0:	009cba20 	.word	0x009cba20
  3c4af4:	009651c0 	.word	0x009651c0
  3c4af8:	00965170 	.word	0x00965170
  3c4afc:	009e99e8 	.word	0x009e99e8
  3c4b00:	0096511c 	.word	0x0096511c
  3c4b04:	000012c8 	.word	0x000012c8
  3c4b08:	009650e0 	.word	0x009650e0
  3c4b0c:	009650ac 	.word	0x009650ac
  3c4b10:	00965078 	.word	0x00965078
  3c4b14:	00965048 	.word	0x00965048
  3c4b18:	e156000b 	cmp	r6, fp
  3c4b1c:	0a00064a 	beq	3c644c <_ZN6GSMain6updateEP12StateMachine+0x20d4>
  3c4b20:	e59bb000 	ldr	fp, [fp]
  3c4b24:	e156000b 	cmp	r6, fp
  3c4b28:	0a000647 	beq	3c644c <_ZN6GSMain6updateEP12StateMachine+0x20d4>
  3c4b2c:	e59b3008 	ldr	r3, [fp, #8]
  3c4b30:	e3530000 	cmp	r3, #0	; 0x0
  3c4b34:	0a00000f 	beq	3c4b78 <_ZN6GSMain6updateEP12StateMachine+0x800>
  3c4b38:	e5931004 	ldr	r1, [r3, #4]
  3c4b3c:	e1a0000a 	mov	r0, sl
  3c4b40:	e28d3fa2 	add	r3, sp, #648	; 0x288
  3c4b44:	e58d3010 	str	r3, [sp, #16]
  3c4b48:	eb1b6cd9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4b4c:	e59d1028 	ldr	r1, [sp, #40]
  3c4b50:	e1a03000 	mov	r3, r0
  3c4b54:	e59d0010 	ldr	r0, [sp, #16]
  3c4b58:	e58d3004 	str	r3, [sp, #4]
  3c4b5c:	eb1b6599 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  3c4b60:	e59d3004 	ldr	r3, [sp, #4]
  3c4b64:	e59d1010 	ldr	r1, [sp, #16]
  3c4b68:	e1a00003 	mov	r0, r3
  3c4b6c:	eb1b6865 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4b70:	e59d0010 	ldr	r0, [sp, #16]
  3c4b74:	eb1b67b2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4b78:	e156000b 	cmp	r6, fp
  3c4b7c:	0a000630 	beq	3c6444 <_ZN6GSMain6updateEP12StateMachine+0x20cc>
  3c4b80:	e59bb000 	ldr	fp, [fp]
  3c4b84:	e156000b 	cmp	r6, fp
  3c4b88:	0a00062d 	beq	3c6444 <_ZN6GSMain6updateEP12StateMachine+0x20cc>
  3c4b8c:	e59b3008 	ldr	r3, [fp, #8]
  3c4b90:	e3530000 	cmp	r3, #0	; 0x0
  3c4b94:	0a00000f 	beq	3c4bd8 <_ZN6GSMain6updateEP12StateMachine+0x860>
  3c4b98:	e5931004 	ldr	r1, [r3, #4]
  3c4b9c:	e1a0000a 	mov	r0, sl
  3c4ba0:	e28dcf9e 	add	ip, sp, #632	; 0x278
  3c4ba4:	e58dc010 	str	ip, [sp, #16]
  3c4ba8:	eb1b6cc1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4bac:	e59d1034 	ldr	r1, [sp, #52]
  3c4bb0:	e1a03000 	mov	r3, r0
  3c4bb4:	e59d0010 	ldr	r0, [sp, #16]
  3c4bb8:	e58d3004 	str	r3, [sp, #4]
  3c4bbc:	eb1b6453 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4bc0:	e59d3004 	ldr	r3, [sp, #4]
  3c4bc4:	e59d1010 	ldr	r1, [sp, #16]
  3c4bc8:	e1a00003 	mov	r0, r3
  3c4bcc:	eb1b684d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4bd0:	e59d0010 	ldr	r0, [sp, #16]
  3c4bd4:	eb1b679a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4bd8:	e156000b 	cmp	r6, fp
  3c4bdc:	0a000616 	beq	3c643c <_ZN6GSMain6updateEP12StateMachine+0x20c4>
  3c4be0:	e59bb000 	ldr	fp, [fp]
  3c4be4:	e156000b 	cmp	r6, fp
  3c4be8:	0a000613 	beq	3c643c <_ZN6GSMain6updateEP12StateMachine+0x20c4>
  3c4bec:	e59b3008 	ldr	r3, [fp, #8]
  3c4bf0:	e3530000 	cmp	r3, #0	; 0x0
  3c4bf4:	0a00000f 	beq	3c4c38 <_ZN6GSMain6updateEP12StateMachine+0x8c0>
  3c4bf8:	e5931004 	ldr	r1, [r3, #4]
  3c4bfc:	e1a0000a 	mov	r0, sl
  3c4c00:	e28d2f9a 	add	r2, sp, #616	; 0x268
  3c4c04:	e58d2010 	str	r2, [sp, #16]
  3c4c08:	eb1b6ca9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4c0c:	e3a01000 	mov	r1, #0	; 0x0
  3c4c10:	e1a03000 	mov	r3, r0
  3c4c14:	e59d0010 	ldr	r0, [sp, #16]
  3c4c18:	e58d3004 	str	r3, [sp, #4]
  3c4c1c:	eb1b643b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4c20:	e59d3004 	ldr	r3, [sp, #4]
  3c4c24:	e59d1010 	ldr	r1, [sp, #16]
  3c4c28:	e1a00003 	mov	r0, r3
  3c4c2c:	eb1b6835 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4c30:	e59d0010 	ldr	r0, [sp, #16]
  3c4c34:	eb1b6782 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4c38:	e156000b 	cmp	r6, fp
  3c4c3c:	0a0005fc 	beq	3c6434 <_ZN6GSMain6updateEP12StateMachine+0x20bc>
  3c4c40:	e59bb000 	ldr	fp, [fp]
  3c4c44:	e156000b 	cmp	r6, fp
  3c4c48:	0a0005f9 	beq	3c6434 <_ZN6GSMain6updateEP12StateMachine+0x20bc>
  3c4c4c:	e59b3008 	ldr	r3, [fp, #8]
  3c4c50:	e3530000 	cmp	r3, #0	; 0x0
  3c4c54:	0a00000f 	beq	3c4c98 <_ZN6GSMain6updateEP12StateMachine+0x920>
  3c4c58:	e5931004 	ldr	r1, [r3, #4]
  3c4c5c:	e1a0000a 	mov	r0, sl
  3c4c60:	e28d3f96 	add	r3, sp, #600	; 0x258
  3c4c64:	e58d3010 	str	r3, [sp, #16]
  3c4c68:	eb1b6c91 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4c6c:	e3a01000 	mov	r1, #0	; 0x0
  3c4c70:	e1a03000 	mov	r3, r0
  3c4c74:	e59d0010 	ldr	r0, [sp, #16]
  3c4c78:	e58d3004 	str	r3, [sp, #4]
  3c4c7c:	eb1b6423 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4c80:	e59d3004 	ldr	r3, [sp, #4]
  3c4c84:	e59d1010 	ldr	r1, [sp, #16]
  3c4c88:	e1a00003 	mov	r0, r3
  3c4c8c:	eb1b681d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4c90:	e59d0010 	ldr	r0, [sp, #16]
  3c4c94:	eb1b676a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4c98:	e156000b 	cmp	r6, fp
  3c4c9c:	0a0005e2 	beq	3c642c <_ZN6GSMain6updateEP12StateMachine+0x20b4>
  3c4ca0:	e59bb000 	ldr	fp, [fp]
  3c4ca4:	e156000b 	cmp	r6, fp
  3c4ca8:	0a0005df 	beq	3c642c <_ZN6GSMain6updateEP12StateMachine+0x20b4>
  3c4cac:	e59b3008 	ldr	r3, [fp, #8]
  3c4cb0:	e3530000 	cmp	r3, #0	; 0x0
  3c4cb4:	0a00000f 	beq	3c4cf8 <_ZN6GSMain6updateEP12StateMachine+0x980>
  3c4cb8:	e5931004 	ldr	r1, [r3, #4]
  3c4cbc:	e1a0000a 	mov	r0, sl
  3c4cc0:	e28dcf92 	add	ip, sp, #584	; 0x248
  3c4cc4:	e58dc010 	str	ip, [sp, #16]
  3c4cc8:	eb1b6c79 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4ccc:	e3a01000 	mov	r1, #0	; 0x0
  3c4cd0:	e1a03000 	mov	r3, r0
  3c4cd4:	e59d0010 	ldr	r0, [sp, #16]
  3c4cd8:	e58d3004 	str	r3, [sp, #4]
  3c4cdc:	eb1b640b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4ce0:	e59d3004 	ldr	r3, [sp, #4]
  3c4ce4:	e59d1010 	ldr	r1, [sp, #16]
  3c4ce8:	e1a00003 	mov	r0, r3
  3c4cec:	eb1b6805 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4cf0:	e59d0010 	ldr	r0, [sp, #16]
  3c4cf4:	eb1b6752 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4cf8:	e156000b 	cmp	r6, fp
  3c4cfc:	0a0005c8 	beq	3c6424 <_ZN6GSMain6updateEP12StateMachine+0x20ac>
  3c4d00:	e59bb000 	ldr	fp, [fp]
  3c4d04:	e156000b 	cmp	r6, fp
  3c4d08:	0a0005c5 	beq	3c6424 <_ZN6GSMain6updateEP12StateMachine+0x20ac>
  3c4d0c:	e59b3008 	ldr	r3, [fp, #8]
  3c4d10:	e3530000 	cmp	r3, #0	; 0x0
  3c4d14:	0a00000f 	beq	3c4d58 <_ZN6GSMain6updateEP12StateMachine+0x9e0>
  3c4d18:	e5931004 	ldr	r1, [r3, #4]
  3c4d1c:	e1a0000a 	mov	r0, sl
  3c4d20:	e28d2f8e 	add	r2, sp, #568	; 0x238
  3c4d24:	e58d2010 	str	r2, [sp, #16]
  3c4d28:	eb1b6c61 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4d2c:	e3a01000 	mov	r1, #0	; 0x0
  3c4d30:	e1a03000 	mov	r3, r0
  3c4d34:	e59d0010 	ldr	r0, [sp, #16]
  3c4d38:	e58d3004 	str	r3, [sp, #4]
  3c4d3c:	eb1b63f3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4d40:	e59d3004 	ldr	r3, [sp, #4]
  3c4d44:	e59d1010 	ldr	r1, [sp, #16]
  3c4d48:	e1a00003 	mov	r0, r3
  3c4d4c:	eb1b67ed 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4d50:	e59d0010 	ldr	r0, [sp, #16]
  3c4d54:	eb1b673a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4d58:	e156000b 	cmp	r6, fp
  3c4d5c:	0a0005ae 	beq	3c641c <_ZN6GSMain6updateEP12StateMachine+0x20a4>
  3c4d60:	e59bb000 	ldr	fp, [fp]
  3c4d64:	e156000b 	cmp	r6, fp
  3c4d68:	0a0005ab 	beq	3c641c <_ZN6GSMain6updateEP12StateMachine+0x20a4>
  3c4d6c:	e59b3008 	ldr	r3, [fp, #8]
  3c4d70:	e3530000 	cmp	r3, #0	; 0x0
  3c4d74:	0a00000f 	beq	3c4db8 <_ZN6GSMain6updateEP12StateMachine+0xa40>
  3c4d78:	e5931004 	ldr	r1, [r3, #4]
  3c4d7c:	e1a0000a 	mov	r0, sl
  3c4d80:	e28d3f8a 	add	r3, sp, #552	; 0x228
  3c4d84:	e58d3010 	str	r3, [sp, #16]
  3c4d88:	eb1b6c49 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4d8c:	e3a01000 	mov	r1, #0	; 0x0
  3c4d90:	e1a03000 	mov	r3, r0
  3c4d94:	e59d0010 	ldr	r0, [sp, #16]
  3c4d98:	e58d3004 	str	r3, [sp, #4]
  3c4d9c:	eb1b63db 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4da0:	e59d3004 	ldr	r3, [sp, #4]
  3c4da4:	e59d1010 	ldr	r1, [sp, #16]
  3c4da8:	e1a00003 	mov	r0, r3
  3c4dac:	eb1b67d5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4db0:	e59d0010 	ldr	r0, [sp, #16]
  3c4db4:	eb1b6722 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4db8:	e156000b 	cmp	r6, fp
  3c4dbc:	0a000594 	beq	3c6414 <_ZN6GSMain6updateEP12StateMachine+0x209c>
  3c4dc0:	e59bb000 	ldr	fp, [fp]
  3c4dc4:	e156000b 	cmp	r6, fp
  3c4dc8:	0a000591 	beq	3c6414 <_ZN6GSMain6updateEP12StateMachine+0x209c>
  3c4dcc:	e59b3008 	ldr	r3, [fp, #8]
  3c4dd0:	e3530000 	cmp	r3, #0	; 0x0
  3c4dd4:	0a00000f 	beq	3c4e18 <_ZN6GSMain6updateEP12StateMachine+0xaa0>
  3c4dd8:	e5931004 	ldr	r1, [r3, #4]
  3c4ddc:	e1a0000a 	mov	r0, sl
  3c4de0:	e28dcf86 	add	ip, sp, #536	; 0x218
  3c4de4:	e58dc010 	str	ip, [sp, #16]
  3c4de8:	eb1b6c31 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4dec:	e3a01000 	mov	r1, #0	; 0x0
  3c4df0:	e1a03000 	mov	r3, r0
  3c4df4:	e59d0010 	ldr	r0, [sp, #16]
  3c4df8:	e58d3004 	str	r3, [sp, #4]
  3c4dfc:	eb1b63c3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4e00:	e59d3004 	ldr	r3, [sp, #4]
  3c4e04:	e59d1010 	ldr	r1, [sp, #16]
  3c4e08:	e1a00003 	mov	r0, r3
  3c4e0c:	eb1b67bd 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4e10:	e59d0010 	ldr	r0, [sp, #16]
  3c4e14:	eb1b670a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4e18:	e156000b 	cmp	r6, fp
  3c4e1c:	0a00057a 	beq	3c640c <_ZN6GSMain6updateEP12StateMachine+0x2094>
  3c4e20:	e59bb000 	ldr	fp, [fp]
  3c4e24:	e156000b 	cmp	r6, fp
  3c4e28:	0a000577 	beq	3c640c <_ZN6GSMain6updateEP12StateMachine+0x2094>
  3c4e2c:	e59b3008 	ldr	r3, [fp, #8]
  3c4e30:	e3530000 	cmp	r3, #0	; 0x0
  3c4e34:	0a00000f 	beq	3c4e78 <_ZN6GSMain6updateEP12StateMachine+0xb00>
  3c4e38:	e5931004 	ldr	r1, [r3, #4]
  3c4e3c:	e1a0000a 	mov	r0, sl
  3c4e40:	e28d2f82 	add	r2, sp, #520	; 0x208
  3c4e44:	e58d2010 	str	r2, [sp, #16]
  3c4e48:	eb1b6c19 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4e4c:	e3a01000 	mov	r1, #0	; 0x0
  3c4e50:	e1a03000 	mov	r3, r0
  3c4e54:	e59d0010 	ldr	r0, [sp, #16]
  3c4e58:	e58d3004 	str	r3, [sp, #4]
  3c4e5c:	eb1b63ab 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4e60:	e59d3004 	ldr	r3, [sp, #4]
  3c4e64:	e59d1010 	ldr	r1, [sp, #16]
  3c4e68:	e1a00003 	mov	r0, r3
  3c4e6c:	eb1b67a5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4e70:	e59d0010 	ldr	r0, [sp, #16]
  3c4e74:	eb1b66f2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4e78:	e156000b 	cmp	r6, fp
  3c4e7c:	0a000560 	beq	3c6404 <_ZN6GSMain6updateEP12StateMachine+0x208c>
  3c4e80:	e59bb000 	ldr	fp, [fp]
  3c4e84:	e156000b 	cmp	r6, fp
  3c4e88:	0a00055d 	beq	3c6404 <_ZN6GSMain6updateEP12StateMachine+0x208c>
  3c4e8c:	e59b3008 	ldr	r3, [fp, #8]
  3c4e90:	e3530000 	cmp	r3, #0	; 0x0
  3c4e94:	0a00000f 	beq	3c4ed8 <_ZN6GSMain6updateEP12StateMachine+0xb60>
  3c4e98:	e5931004 	ldr	r1, [r3, #4]
  3c4e9c:	e1a0000a 	mov	r0, sl
  3c4ea0:	e28d3f7e 	add	r3, sp, #504	; 0x1f8
  3c4ea4:	e58d3010 	str	r3, [sp, #16]
  3c4ea8:	eb1b6c01 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4eac:	e3a01000 	mov	r1, #0	; 0x0
  3c4eb0:	e1a03000 	mov	r3, r0
  3c4eb4:	e59d0010 	ldr	r0, [sp, #16]
  3c4eb8:	e58d3004 	str	r3, [sp, #4]
  3c4ebc:	eb1b6393 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4ec0:	e59d3004 	ldr	r3, [sp, #4]
  3c4ec4:	e59d1010 	ldr	r1, [sp, #16]
  3c4ec8:	e1a00003 	mov	r0, r3
  3c4ecc:	eb1b678d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4ed0:	e59d0010 	ldr	r0, [sp, #16]
  3c4ed4:	eb1b66da 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4ed8:	e156000b 	cmp	r6, fp
  3c4edc:	0a000546 	beq	3c63fc <_ZN6GSMain6updateEP12StateMachine+0x2084>
  3c4ee0:	e59bb000 	ldr	fp, [fp]
  3c4ee4:	e156000b 	cmp	r6, fp
  3c4ee8:	0a000543 	beq	3c63fc <_ZN6GSMain6updateEP12StateMachine+0x2084>
  3c4eec:	e59b3008 	ldr	r3, [fp, #8]
  3c4ef0:	e3530000 	cmp	r3, #0	; 0x0
  3c4ef4:	0a00000f 	beq	3c4f38 <_ZN6GSMain6updateEP12StateMachine+0xbc0>
  3c4ef8:	e5931004 	ldr	r1, [r3, #4]
  3c4efc:	e1a0000a 	mov	r0, sl
  3c4f00:	e28dcf7a 	add	ip, sp, #488	; 0x1e8
  3c4f04:	e58dc010 	str	ip, [sp, #16]
  3c4f08:	eb1b6be9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4f0c:	e3a01000 	mov	r1, #0	; 0x0
  3c4f10:	e1a03000 	mov	r3, r0
  3c4f14:	e59d0010 	ldr	r0, [sp, #16]
  3c4f18:	e58d3004 	str	r3, [sp, #4]
  3c4f1c:	eb1b637b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4f20:	e59d3004 	ldr	r3, [sp, #4]
  3c4f24:	e59d1010 	ldr	r1, [sp, #16]
  3c4f28:	e1a00003 	mov	r0, r3
  3c4f2c:	eb1b6775 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4f30:	e59d0010 	ldr	r0, [sp, #16]
  3c4f34:	eb1b66c2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4f38:	e156000b 	cmp	r6, fp
  3c4f3c:	0a00052c 	beq	3c63f4 <_ZN6GSMain6updateEP12StateMachine+0x207c>
  3c4f40:	e59bb000 	ldr	fp, [fp]
  3c4f44:	e156000b 	cmp	r6, fp
  3c4f48:	0a000529 	beq	3c63f4 <_ZN6GSMain6updateEP12StateMachine+0x207c>
  3c4f4c:	e59b3008 	ldr	r3, [fp, #8]
  3c4f50:	e3530000 	cmp	r3, #0	; 0x0
  3c4f54:	0a00000f 	beq	3c4f98 <_ZN6GSMain6updateEP12StateMachine+0xc20>
  3c4f58:	e5931004 	ldr	r1, [r3, #4]
  3c4f5c:	e1a0000a 	mov	r0, sl
  3c4f60:	e28d2f76 	add	r2, sp, #472	; 0x1d8
  3c4f64:	e58d2010 	str	r2, [sp, #16]
  3c4f68:	eb1b6bd1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4f6c:	e3a01000 	mov	r1, #0	; 0x0
  3c4f70:	e1a03000 	mov	r3, r0
  3c4f74:	e59d0010 	ldr	r0, [sp, #16]
  3c4f78:	e58d3004 	str	r3, [sp, #4]
  3c4f7c:	eb1b6363 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4f80:	e59d3004 	ldr	r3, [sp, #4]
  3c4f84:	e59d1010 	ldr	r1, [sp, #16]
  3c4f88:	e1a00003 	mov	r0, r3
  3c4f8c:	eb1b675d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4f90:	e59d0010 	ldr	r0, [sp, #16]
  3c4f94:	eb1b66aa 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4f98:	e156000b 	cmp	r6, fp
  3c4f9c:	0a000512 	beq	3c63ec <_ZN6GSMain6updateEP12StateMachine+0x2074>
  3c4fa0:	e59bb000 	ldr	fp, [fp]
  3c4fa4:	e156000b 	cmp	r6, fp
  3c4fa8:	0a00050f 	beq	3c63ec <_ZN6GSMain6updateEP12StateMachine+0x2074>
  3c4fac:	e59b3008 	ldr	r3, [fp, #8]
  3c4fb0:	e3530000 	cmp	r3, #0	; 0x0
  3c4fb4:	0a00000f 	beq	3c4ff8 <_ZN6GSMain6updateEP12StateMachine+0xc80>
  3c4fb8:	e5931004 	ldr	r1, [r3, #4]
  3c4fbc:	e1a0000a 	mov	r0, sl
  3c4fc0:	e28d3f72 	add	r3, sp, #456	; 0x1c8
  3c4fc4:	e58d3010 	str	r3, [sp, #16]
  3c4fc8:	eb1b6bb9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c4fcc:	e3a01000 	mov	r1, #0	; 0x0
  3c4fd0:	e1a03000 	mov	r3, r0
  3c4fd4:	e59d0010 	ldr	r0, [sp, #16]
  3c4fd8:	e58d3004 	str	r3, [sp, #4]
  3c4fdc:	eb1b634b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c4fe0:	e59d3004 	ldr	r3, [sp, #4]
  3c4fe4:	e59d1010 	ldr	r1, [sp, #16]
  3c4fe8:	e1a00003 	mov	r0, r3
  3c4fec:	eb1b6745 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c4ff0:	e59d0010 	ldr	r0, [sp, #16]
  3c4ff4:	eb1b6692 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c4ff8:	e156000b 	cmp	r6, fp
  3c4ffc:	0a0004f8 	beq	3c63e4 <_ZN6GSMain6updateEP12StateMachine+0x206c>
  3c5000:	e59b3000 	ldr	r3, [fp]
  3c5004:	e1560003 	cmp	r6, r3
  3c5008:	0a0004f5 	beq	3c63e4 <_ZN6GSMain6updateEP12StateMachine+0x206c>
  3c500c:	e5932008 	ldr	r2, [r3, #8]
  3c5010:	e3520000 	cmp	r2, #0	; 0x0
  3c5014:	0a000011 	beq	3c5060 <_ZN6GSMain6updateEP12StateMachine+0xce8>
  3c5018:	e5921004 	ldr	r1, [r2, #4]
  3c501c:	e1a0000a 	mov	r0, sl
  3c5020:	e58d3004 	str	r3, [sp, #4]
  3c5024:	eb1b6ba2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5028:	e28dbd07 	add	fp, sp, #448	; 0x1c0
  3c502c:	e3a01000 	mov	r1, #0	; 0x0
  3c5030:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c5034:	e1a02000 	mov	r2, r0
  3c5038:	e1a0000b 	mov	r0, fp
  3c503c:	e58d2008 	str	r2, [sp, #8]
  3c5040:	eb1b6332 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5044:	e59d2008 	ldr	r2, [sp, #8]
  3c5048:	e1a0100b 	mov	r1, fp
  3c504c:	e1a00002 	mov	r0, r2
  3c5050:	eb1b672c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5054:	e1a0000b 	mov	r0, fp
  3c5058:	eb1b6679 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c505c:	e59d3004 	ldr	r3, [sp, #4]
  3c5060:	e1560003 	cmp	r6, r3
  3c5064:	0a0004dc 	beq	3c63dc <_ZN6GSMain6updateEP12StateMachine+0x2064>
  3c5068:	e5933000 	ldr	r3, [r3]
  3c506c:	e1560003 	cmp	r6, r3
  3c5070:	0a0004d9 	beq	3c63dc <_ZN6GSMain6updateEP12StateMachine+0x2064>
  3c5074:	e5932008 	ldr	r2, [r3, #8]
  3c5078:	e3520000 	cmp	r2, #0	; 0x0
  3c507c:	0a000011 	beq	3c50c8 <_ZN6GSMain6updateEP12StateMachine+0xd50>
  3c5080:	e5921004 	ldr	r1, [r2, #4]
  3c5084:	e1a0000a 	mov	r0, sl
  3c5088:	e58d3004 	str	r3, [sp, #4]
  3c508c:	eb1b6b88 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5090:	e28dbe1b 	add	fp, sp, #432	; 0x1b0
  3c5094:	e3a01000 	mov	r1, #0	; 0x0
  3c5098:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c509c:	e1a02000 	mov	r2, r0
  3c50a0:	e1a0000b 	mov	r0, fp
  3c50a4:	e58d2008 	str	r2, [sp, #8]
  3c50a8:	eb1b6318 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c50ac:	e59d2008 	ldr	r2, [sp, #8]
  3c50b0:	e1a0100b 	mov	r1, fp
  3c50b4:	e1a00002 	mov	r0, r2
  3c50b8:	eb1b6712 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c50bc:	e1a0000b 	mov	r0, fp
  3c50c0:	eb1b665f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c50c4:	e59d3004 	ldr	r3, [sp, #4]
  3c50c8:	e1560003 	cmp	r6, r3
  3c50cc:	0a000013 	beq	3c5120 <_ZN6GSMain6updateEP12StateMachine+0xda8>
  3c50d0:	e5933000 	ldr	r3, [r3]
  3c50d4:	e1560003 	cmp	r6, r3
  3c50d8:	0a000010 	beq	3c5120 <_ZN6GSMain6updateEP12StateMachine+0xda8>
  3c50dc:	e5933008 	ldr	r3, [r3, #8]
  3c50e0:	e3530000 	cmp	r3, #0	; 0x0
  3c50e4:	0a00000d 	beq	3c5120 <_ZN6GSMain6updateEP12StateMachine+0xda8>
  3c50e8:	e5931004 	ldr	r1, [r3, #4]
  3c50ec:	e1a0000a 	mov	r0, sl
  3c50f0:	eb1b6b6f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c50f4:	e28d6e1a 	add	r6, sp, #416	; 0x1a0
  3c50f8:	e2466008 	sub	r6, r6, #8	; 0x8
  3c50fc:	e3a01000 	mov	r1, #0	; 0x0
  3c5100:	e1a0b000 	mov	fp, r0
  3c5104:	e1a00006 	mov	r0, r6
  3c5108:	eb1b6300 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c510c:	e1a0000b 	mov	r0, fp
  3c5110:	e1a01006 	mov	r1, r6
  3c5114:	eb1b66fb 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5118:	e1a00006 	mov	r0, r6
  3c511c:	eb1b6648 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5120:	e51f1644 	ldr	r1, [pc, #-1604]	; 3c4ae4 <_ZN6GSMain6updateEP12StateMachine+0x76c>
  3c5124:	e3a06000 	mov	r6, #0	; 0x0
  3c5128:	e59d0018 	ldr	r0, [sp, #24]
  3c512c:	e08f1001 	add	r1, pc, r1
  3c5130:	eb1b6b5f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5134:	e1a0100a 	mov	r1, sl
  3c5138:	eb1b66f2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c513c:	e59d1018 	ldr	r1, [sp, #24]
  3c5140:	e59d0020 	ldr	r0, [sp, #32]
  3c5144:	eb1b8646 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3c5148:	e3a0000c 	mov	r0, #12	; 0xc
  3c514c:	ebff1d42 	bl	38c65c <_Znwj>
  3c5150:	e51f2670 	ldr	r2, [pc, #-1648]	; 3c4ae8 <_ZN6GSMain6updateEP12StateMachine+0x770>
  3c5154:	e51f1670 	ldr	r1, [pc, #-1648]	; 3c4aec <_ZN6GSMain6updateEP12StateMachine+0x774>
  3c5158:	e7942002 	ldr	r2, [r4, r2]
  3c515c:	e08f1001 	add	r1, pc, r1
  3c5160:	e282200c 	add	r2, r2, #12	; 0xc
  3c5164:	e1a03000 	mov	r3, r0
  3c5168:	e59d002c 	ldr	r0, [sp, #44]
  3c516c:	e5836000 	str	r6, [r3]
  3c5170:	e5836004 	str	r6, [r3, #4]
  3c5174:	e5832008 	str	r2, [r3, #8]
  3c5178:	e58d357c 	str	r3, [sp, #1404]
  3c517c:	eb1aa66b 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  3c5180:	e51f1698 	ldr	r1, [pc, #-1688]	; 3c4af0 <_ZN6GSMain6updateEP12StateMachine+0x778>
  3c5184:	e08f1001 	add	r1, pc, r1
  3c5188:	e590b004 	ldr	fp, [r0, #4]
  3c518c:	e1a0000b 	mov	r0, fp
  3c5190:	ebfeae28 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c5194:	e1500006 	cmp	r0, r6
  3c5198:	0a000467 	beq	3c633c <_ZN6GSMain6updateEP12StateMachine+0x1fc4>
  3c519c:	e51f16b0 	ldr	r1, [pc, #-1712]	; 3c4af4 <_ZN6GSMain6updateEP12StateMachine+0x77c>
  3c51a0:	e1a0000b 	mov	r0, fp
  3c51a4:	e08f1001 	add	r1, pc, r1
  3c51a8:	ebfeae22 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c51ac:	e1500006 	cmp	r0, r6
  3c51b0:	0a000461 	beq	3c633c <_ZN6GSMain6updateEP12StateMachine+0x1fc4>
  3c51b4:	e59d357c 	ldr	r3, [sp, #1404]
  3c51b8:	e5836004 	str	r6, [r3, #4]
  3c51bc:	e59d357c 	ldr	r3, [sp, #1404]
  3c51c0:	e59d2580 	ldr	r2, [sp, #1408]
  3c51c4:	e5832000 	str	r2, [r3]
  3c51c8:	e59d357c 	ldr	r3, [sp, #1404]
  3c51cc:	e5933004 	ldr	r3, [r3, #4]
  3c51d0:	e3530002 	cmp	r3, #2	; 0x2
  3c51d4:	0a0004b7 	beq	3c64b8 <_ZN6GSMain6updateEP12StateMachine+0x2140>
  3c51d8:	e5d93120 	ldrb	r3, [r9, #288]
  3c51dc:	e3530000 	cmp	r3, #0	; 0x0
  3c51e0:	0a00007e 	beq	3c53e0 <_ZN6GSMain6updateEP12StateMachine+0x1068>
  3c51e4:	e28d6fc6 	add	r6, sp, #792	; 0x318
  3c51e8:	e3a01000 	mov	r1, #0	; 0x0
  3c51ec:	e1a00006 	mov	r0, r6
  3c51f0:	e28dbd06 	add	fp, sp, #384	; 0x180
  3c51f4:	eb1b6291 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c51f8:	e51f1708 	ldr	r1, [pc, #-1800]	; 3c4af8 <_ZN6GSMain6updateEP12StateMachine+0x780>
  3c51fc:	e1a00006 	mov	r0, r6
  3c5200:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c5204:	e08f1001 	add	r1, pc, r1
  3c5208:	eb1b6b29 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c520c:	e59d257c 	ldr	r2, [sp, #1404]
  3c5210:	e5921004 	ldr	r1, [r2, #4]
  3c5214:	e1a03000 	mov	r3, r0
  3c5218:	e1a0000b 	mov	r0, fp
  3c521c:	e58d3004 	str	r3, [sp, #4]
  3c5220:	eb1b62ba 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5224:	e59d3004 	ldr	r3, [sp, #4]
  3c5228:	e1a0100b 	mov	r1, fp
  3c522c:	e1a00003 	mov	r0, r3
  3c5230:	eb1b66b4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5234:	e1a0000b 	mov	r0, fp
  3c5238:	eb1b6601 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c523c:	e51f1748 	ldr	r1, [pc, #-1864]	; 3c4afc <_ZN6GSMain6updateEP12StateMachine+0x784>
  3c5240:	e1a00006 	mov	r0, r6
  3c5244:	e28dbe17 	add	fp, sp, #368	; 0x170
  3c5248:	e08f1001 	add	r1, pc, r1
  3c524c:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c5250:	eb1b6b17 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5254:	e59d1018 	ldr	r1, [sp, #24]
  3c5258:	eb1b66aa 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c525c:	e51f1764 	ldr	r1, [pc, #-1892]	; 3c4b00 <_ZN6GSMain6updateEP12StateMachine+0x788>
  3c5260:	e1a00006 	mov	r0, r6
  3c5264:	e08f1001 	add	r1, pc, r1
  3c5268:	eb1b6b11 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c526c:	e51f2770 	ldr	r2, [pc, #-1904]	; 3c4b04 <_ZN6GSMain6updateEP12StateMachine+0x78c>
  3c5270:	e7942002 	ldr	r2, [r4, r2]
  3c5274:	e5921000 	ldr	r1, [r2]
  3c5278:	e1a03000 	mov	r3, r0
  3c527c:	e1a0000b 	mov	r0, fp
  3c5280:	e58d3004 	str	r3, [sp, #4]
  3c5284:	eb1b62a1 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5288:	e59d3004 	ldr	r3, [sp, #4]
  3c528c:	e1a0100b 	mov	r1, fp
  3c5290:	e1a00003 	mov	r0, r3
  3c5294:	eb1b669b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5298:	e1a0000b 	mov	r0, fp
  3c529c:	eb1b65e8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c52a0:	e51f17a0 	ldr	r1, [pc, #-1952]	; 3c4b08 <_ZN6GSMain6updateEP12StateMachine+0x790>
  3c52a4:	e1a00006 	mov	r0, r6
  3c52a8:	e28dbe16 	add	fp, sp, #352	; 0x160
  3c52ac:	e08f1001 	add	r1, pc, r1
  3c52b0:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c52b4:	eb1b6afe 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c52b8:	e599108c 	ldr	r1, [r9, #140]
  3c52bc:	e1a03000 	mov	r3, r0
  3c52c0:	e1a0000b 	mov	r0, fp
  3c52c4:	e58d3004 	str	r3, [sp, #4]
  3c52c8:	eb1b6290 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c52cc:	e59d3004 	ldr	r3, [sp, #4]
  3c52d0:	e1a0100b 	mov	r1, fp
  3c52d4:	e1a00003 	mov	r0, r3
  3c52d8:	eb1b668a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c52dc:	e1a0000b 	mov	r0, fp
  3c52e0:	eb1b65d7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c52e4:	e51f17e0 	ldr	r1, [pc, #-2016]	; 3c4b0c <_ZN6GSMain6updateEP12StateMachine+0x794>
  3c52e8:	e1a00006 	mov	r0, r6
  3c52ec:	e28dbe15 	add	fp, sp, #336	; 0x150
  3c52f0:	e08f1001 	add	r1, pc, r1
  3c52f4:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c52f8:	eb1b6aed 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c52fc:	e1a03000 	mov	r3, r0
  3c5300:	e2890008 	add	r0, r9, #8	; 0x8
  3c5304:	e58d3004 	str	r3, [sp, #4]
  3c5308:	eb010081 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  3c530c:	e1a01000 	mov	r1, r0
  3c5310:	e1a0000b 	mov	r0, fp
  3c5314:	eb1b627d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5318:	e59d3004 	ldr	r3, [sp, #4]
  3c531c:	e1a0100b 	mov	r1, fp
  3c5320:	e1a00003 	mov	r0, r3
  3c5324:	eb1b6677 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5328:	e1a0000b 	mov	r0, fp
  3c532c:	eb1b65c4 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5330:	e51f1828 	ldr	r1, [pc, #-2088]	; 3c4b10 <_ZN6GSMain6updateEP12StateMachine+0x798>
  3c5334:	e1a00006 	mov	r0, r6
  3c5338:	e28dbd05 	add	fp, sp, #320	; 0x140
  3c533c:	e08f1001 	add	r1, pc, r1
  3c5340:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c5344:	eb1b6ada 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5348:	e1a03000 	mov	r3, r0
  3c534c:	e2890014 	add	r0, r9, #20	; 0x14
  3c5350:	e58d3004 	str	r3, [sp, #4]
  3c5354:	eb01006e 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  3c5358:	e1a01000 	mov	r1, r0
  3c535c:	e1a0000b 	mov	r0, fp
  3c5360:	eb1b626a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5364:	e59d3004 	ldr	r3, [sp, #4]
  3c5368:	e1a0100b 	mov	r1, fp
  3c536c:	e1a00003 	mov	r0, r3
  3c5370:	eb1b6664 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5374:	e1a0000b 	mov	r0, fp
  3c5378:	eb1b65b1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c537c:	e51f1870 	ldr	r1, [pc, #-2160]	; 3c4b14 <_ZN6GSMain6updateEP12StateMachine+0x79c>
  3c5380:	e1a00006 	mov	r0, r6
  3c5384:	e28dbe13 	add	fp, sp, #304	; 0x130
  3c5388:	e08f1001 	add	r1, pc, r1
  3c538c:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c5390:	eb1b6ac7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5394:	e1a03000 	mov	r3, r0
  3c5398:	e2890020 	add	r0, r9, #32	; 0x20
  3c539c:	e58d3004 	str	r3, [sp, #4]
  3c53a0:	eb010060 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  3c53a4:	e1a01000 	mov	r1, r0
  3c53a8:	e1a0000b 	mov	r0, fp
  3c53ac:	eb1b6257 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c53b0:	e59d3004 	ldr	r3, [sp, #4]
  3c53b4:	e1a0100b 	mov	r1, fp
  3c53b8:	e1a00003 	mov	r0, r3
  3c53bc:	eb1b6651 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c53c0:	e1a0000b 	mov	r0, fp
  3c53c4:	eb1b659e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c53c8:	e1a00009 	mov	r0, r9
  3c53cc:	e1a01006 	mov	r1, r6
  3c53d0:	e3a02001 	mov	r2, #1	; 0x1
  3c53d4:	eb21ae28 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  3c53d8:	e1a00006 	mov	r0, r6
  3c53dc:	eb1b6598 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c53e0:	e59d3020 	ldr	r3, [sp, #32]
  3c53e4:	e28d0e57 	add	r0, sp, #1392	; 0x570
  3c53e8:	e2800004 	add	r0, r0, #4	; 0x4
  3c53ec:	e2896048 	add	r6, r9, #72	; 0x48
  3c53f0:	e2831004 	add	r1, r3, #4	; 0x4
  3c53f4:	e59d357c 	ldr	r3, [sp, #1404]
  3c53f8:	e2833008 	add	r3, r3, #8	; 0x8
  3c53fc:	e58d3004 	str	r3, [sp, #4]
  3c5400:	eb229744 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3c5404:	e59db574 	ldr	fp, [sp, #1396]
  3c5408:	e1a0000b 	mov	r0, fp
  3c540c:	ebfeac54 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3c5410:	e59d3004 	ldr	r3, [sp, #4]
  3c5414:	e1a0100b 	mov	r1, fp
  3c5418:	e1a02000 	mov	r2, r0
  3c541c:	e1a00003 	mov	r0, r3
  3c5420:	eb22aa58 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3c5424:	e59d0574 	ldr	r0, [sp, #1396]
  3c5428:	e28d1e5b 	add	r1, sp, #1456	; 0x5b0
  3c542c:	e240000c 	sub	r0, r0, #12	; 0xc
  3c5430:	eb22a2d0 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c5434:	e1a00006 	mov	r0, r6
  3c5438:	eb14c553 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  3c543c:	e5992040 	ldr	r2, [r9, #64]
  3c5440:	e5993038 	ldr	r3, [r9, #56]
  3c5444:	e2422004 	sub	r2, r2, #4	; 0x4
  3c5448:	e1530002 	cmp	r3, r2
  3c544c:	0a000472 	beq	3c661c <_ZN6GSMain6updateEP12StateMachine+0x22a4>
  3c5450:	e3530000 	cmp	r3, #0	; 0x0
  3c5454:	159d257c 	ldrne	r2, [sp, #1404]
  3c5458:	15832000 	strne	r2, [r3]
  3c545c:	15993038 	ldrne	r3, [r9, #56]
  3c5460:	e2833004 	add	r3, r3, #4	; 0x4
  3c5464:	e5893038 	str	r3, [r9, #56]
  3c5468:	e1a00006 	mov	r0, r6
  3c546c:	eb14c54a 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  3c5470:	e1a0000a 	mov	r0, sl
  3c5474:	eb1b6572 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5478:	e59d0018 	ldr	r0, [sp, #24]
  3c547c:	eb1b6570 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5480:	e59d0030 	ldr	r0, [sp, #48]
  3c5484:	eb2290f5 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3c5488:	e59d0028 	ldr	r0, [sp, #40]
  3c548c:	eb22a5f8 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c5490:	e59d001c 	ldr	r0, [sp, #28]
  3c5494:	eb22a5f6 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c5498:	e59da014 	ldr	sl, [sp, #20]
  3c549c:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  3c54a0:	e59d0124 	ldr	r0, [sp, #292]
  3c54a4:	e3a02000 	mov	r2, #0	; 0x0
  3c54a8:	e281100c 	add	r1, r1, #12	; 0xc
  3c54ac:	e794300a 	ldr	r3, [r4, sl]
  3c54b0:	e240000c 	sub	r0, r0, #12	; 0xc
  3c54b4:	e5c32000 	strb	r2, [r3]
  3c54b8:	eb22a2ae 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c54bc:	e59d0120 	ldr	r0, [sp, #288]
  3c54c0:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  3c54c4:	e2811008 	add	r1, r1, #8	; 0x8
  3c54c8:	e240000c 	sub	r0, r0, #12	; 0xc
  3c54cc:	eb22a2a9 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c54d0:	e59d011c 	ldr	r0, [sp, #284]
  3c54d4:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  3c54d8:	e2811004 	add	r1, r1, #4	; 0x4
  3c54dc:	e240000c 	sub	r0, r0, #12	; 0xc
  3c54e0:	eb22a2a4 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c54e4:	e59d0118 	ldr	r0, [sp, #280]
  3c54e8:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  3c54ec:	e240000c 	sub	r0, r0, #12	; 0xc
  3c54f0:	eb22a2a0 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c54f4:	e59d0114 	ldr	r0, [sp, #276]
  3c54f8:	e28d1e59 	add	r1, sp, #1424	; 0x590
  3c54fc:	e281100c 	add	r1, r1, #12	; 0xc
  3c5500:	e240000c 	sub	r0, r0, #12	; 0xc
  3c5504:	eb22a29b 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c5508:	eafffbe4 	b	3c44a0 <_ZN6GSMain6updateEP12StateMachine+0x128>
  3c550c:	ed9f8b01 	vldr	d8, [pc, #4]	; 3c5518 <_ZN6GSMain6updateEP12StateMachine+0x11a0>
  3c5510:	eafffc62 	b	3c46a0 <_ZN6GSMain6updateEP12StateMachine+0x328>
  3c5514:	e320f000 	nop	{0}
  3c5518:	00000000 	.word	0x00000000
  3c551c:	00000000 	.word	0x00000000
  3c5520:	00002918 	.word	0x00002918
  3c5524:	000036dc 	.word	0x000036dc
  3c5528:	00001304 	.word	0x00001304
  3c552c:	0000220c 	.word	0x0000220c
  3c5530:	009ed8e0 	.word	0x009ed8e0
  3c5534:	0099f71c 	.word	0x0099f71c
  3c5538:	00964bc8 	.word	0x00964bc8
  3c553c:	00964bac 	.word	0x00964bac
  3c5540:	00964ba8 	.word	0x00964ba8
  3c5544:	009caf6c 	.word	0x009caf6c
  3c5548:	009d8004 	.word	0x009d8004
  3c554c:	00004b4c 	.word	0x00004b4c
  3c5550:	00964370 	.word	0x00964370
  3c5554:	009cab94 	.word	0x009cab94
  3c5558:	00964334 	.word	0x00964334
  3c555c:	009642dc 	.word	0x009642dc
  3c5560:	009e8b34 	.word	0x009e8b34
  3c5564:	0096426c 	.word	0x0096426c
  3c5568:	000012c8 	.word	0x000012c8
  3c556c:	0096423c 	.word	0x0096423c
  3c5570:	00964218 	.word	0x00964218
  3c5574:	009641f4 	.word	0x009641f4
  3c5578:	009641d4 	.word	0x009641d4
  3c557c:	00003748 	.word	0x00003748
  3c5580:	00963ea4 	.word	0x00963ea4
  3c5584:	009d7aac 	.word	0x009d7aac
  3c5588:	009adfb8 	.word	0x009adfb8
  3c558c:	00963df0 	.word	0x00963df0
  3c5590:	e51f2078 	ldr	r2, [pc, #-120]	; 3c5520 <_ZN6GSMain6updateEP12StateMachine+0x11a8>
  3c5594:	e305118c 	movw	r1, #20876	; 0x518c
  3c5598:	e7943006 	ldr	r3, [r4, r6]
  3c559c:	e7942002 	ldr	r2, [r4, r2]
  3c55a0:	e5933000 	ldr	r3, [r3]
  3c55a4:	e5d20000 	ldrb	r0, [r2]
  3c55a8:	e30223eb 	movw	r2, #9195	; 0x23eb
  3c55ac:	e3500000 	cmp	r0, #0	; 0x0
  3c55b0:	11a01002 	movne	r1, r2
  3c55b4:	e3530001 	cmp	r3, #1	; 0x1
  3c55b8:	e58d103c 	str	r1, [sp, #60]
  3c55bc:	0a0003ac 	beq	3c6474 <_ZN6GSMain6updateEP12StateMachine+0x20fc>
  3c55c0:	eb21ad96 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3c55c4:	e51f30a8 	ldr	r3, [pc, #-168]	; 3c5524 <_ZN6GSMain6updateEP12StateMachine+0x11ac>
  3c55c8:	e28dce59 	add	ip, sp, #1424	; 0x590
  3c55cc:	e24a1004 	sub	r1, sl, #4	; 0x4
  3c55d0:	e28cc008 	add	ip, ip, #8	; 0x8
  3c55d4:	e58dc028 	str	ip, [sp, #40]
  3c55d8:	e7942003 	ldr	r2, [r4, r3]
  3c55dc:	e28d3e59 	add	r3, sp, #1424	; 0x590
  3c55e0:	e58d3010 	str	r3, [sp, #16]
  3c55e4:	e28da060 	add	sl, sp, #96	; 0x60
  3c55e8:	e51f30c8 	ldr	r3, [pc, #-200]	; 3c5528 <_ZN6GSMain6updateEP12StateMachine+0x11b0>
  3c55ec:	e5922000 	ldr	r2, [r2]
  3c55f0:	e58da020 	str	sl, [sp, #32]
  3c55f4:	e7943003 	ldr	r3, [r4, r3]
  3c55f8:	e58d2048 	str	r2, [sp, #72]
  3c55fc:	e5933000 	ldr	r3, [r3]
  3c5600:	e58d3040 	str	r3, [sp, #64]
  3c5604:	e1a09000 	mov	r9, r0
  3c5608:	e1a0000c 	mov	r0, ip
  3c560c:	e51fc0e8 	ldr	ip, [pc, #-232]	; 3c552c <_ZN6GSMain6updateEP12StateMachine+0x11b4>
  3c5610:	e794c00c 	ldr	ip, [r4, ip]
  3c5614:	e1cca0d0 	ldrd	sl, [ip]
  3c5618:	e1cda5f0 	strd	sl, [sp, #80]
  3c561c:	e59db020 	ldr	fp, [sp, #32]
  3c5620:	e24bb008 	sub	fp, fp, #8	; 0x8
  3c5624:	e58db030 	str	fp, [sp, #48]
  3c5628:	eb22a7e3 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  3c562c:	e7943006 	ldr	r3, [r4, r6]
  3c5630:	e59d1028 	ldr	r1, [sp, #40]
  3c5634:	e59d0010 	ldr	r0, [sp, #16]
  3c5638:	e5933000 	ldr	r3, [r3]
  3c563c:	e58d3038 	str	r3, [sp, #56]
  3c5640:	eb22a7dd 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  3c5644:	e59d0030 	ldr	r0, [sp, #48]
  3c5648:	e30233dd 	movw	r3, #9181	; 0x23dd
  3c564c:	e58d357c 	str	r3, [sp, #1404]
  3c5650:	eb015371 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3c5654:	e599305c 	ldr	r3, [r9, #92]
  3c5658:	e289c058 	add	ip, r9, #88	; 0x58
  3c565c:	e1a0000c 	mov	r0, ip
  3c5660:	e3530000 	cmp	r3, #0	; 0x0
  3c5664:	0a000007 	beq	3c5688 <_ZN6GSMain6updateEP12StateMachine+0x1310>
  3c5668:	e59d157c 	ldr	r1, [sp, #1404]
  3c566c:	e5932010 	ldr	r2, [r3, #16]
  3c5670:	e1520001 	cmp	r2, r1
  3c5674:	a1a00003 	movge	r0, r3
  3c5678:	b593300c 	ldrlt	r3, [r3, #12]
  3c567c:	a5933008 	ldrge	r3, [r3, #8]
  3c5680:	e3530000 	cmp	r3, #0	; 0x0
  3c5684:	1afffff8 	bne	3c566c <_ZN6GSMain6updateEP12StateMachine+0x12f4>
  3c5688:	e15c0000 	cmp	ip, r0
  3c568c:	0a000003 	beq	3c56a0 <_ZN6GSMain6updateEP12StateMachine+0x1328>
  3c5690:	e5903010 	ldr	r3, [r0, #16]
  3c5694:	e59d257c 	ldr	r2, [sp, #1404]
  3c5698:	e1520003 	cmp	r2, r3
  3c569c:	aa000000 	bge	3c56a4 <_ZN6GSMain6updateEP12StateMachine+0x132c>
  3c56a0:	e1a0000c 	mov	r0, ip
  3c56a4:	e15c0000 	cmp	ip, r0
  3c56a8:	0a00036e 	beq	3c6468 <_ZN6GSMain6updateEP12StateMachine+0x20f0>
  3c56ac:	e28d1e57 	add	r1, sp, #1392	; 0x570
  3c56b0:	e2890054 	add	r0, r9, #84	; 0x54
  3c56b4:	e281100c 	add	r1, r1, #12	; 0xc
  3c56b8:	e28dbe52 	add	fp, sp, #1312	; 0x520
  3c56bc:	eb00ff29 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  3c56c0:	e28dce55 	add	ip, sp, #1360	; 0x550
  3c56c4:	e28cc008 	add	ip, ip, #8	; 0x8
  3c56c8:	e28d2e51 	add	r2, sp, #1296	; 0x510
  3c56cc:	e58dc018 	str	ip, [sp, #24]
  3c56d0:	e28d3c05 	add	r3, sp, #1280	; 0x500
  3c56d4:	e28dce4f 	add	ip, sp, #1264	; 0x4f0
  3c56d8:	e2822008 	add	r2, r2, #8	; 0x8
  3c56dc:	e28cc008 	add	ip, ip, #8	; 0x8
  3c56e0:	e58d200c 	str	r2, [sp, #12]
  3c56e4:	e58dc02c 	str	ip, [sp, #44]
  3c56e8:	e2833008 	add	r3, r3, #8	; 0x8
  3c56ec:	e58d3024 	str	r3, [sp, #36]
  3c56f0:	e3a01007 	mov	r1, #7	; 0x7
  3c56f4:	e28bb008 	add	fp, fp, #8	; 0x8
  3c56f8:	e28dad15 	add	sl, sp, #1344	; 0x540
  3c56fc:	e28aa008 	add	sl, sl, #8	; 0x8
  3c5700:	e5900000 	ldr	r0, [r0]
  3c5704:	e58d0034 	str	r0, [sp, #52]
  3c5708:	e59d0018 	ldr	r0, [sp, #24]
  3c570c:	eb1b614b 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c5710:	e51f11e8 	ldr	r1, [pc, #-488]	; 3c5530 <_ZN6GSMain6updateEP12StateMachine+0x11b8>
  3c5714:	e59d0018 	ldr	r0, [sp, #24]
  3c5718:	e08f1001 	add	r1, pc, r1
  3c571c:	e59d6034 	ldr	r6, [sp, #52]
  3c5720:	eb1b69e3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5724:	e59d157c 	ldr	r1, [sp, #1404]
  3c5728:	e1a03000 	mov	r3, r0
  3c572c:	e1a0000b 	mov	r0, fp
  3c5730:	e58d3004 	str	r3, [sp, #4]
  3c5734:	eb1b6175 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5738:	e59d3004 	ldr	r3, [sp, #4]
  3c573c:	e1a0100b 	mov	r1, fp
  3c5740:	e1a00003 	mov	r0, r3
  3c5744:	eb1b656f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5748:	e1a0000b 	mov	r0, fp
  3c574c:	eb1b64bc 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5750:	e51f1224 	ldr	r1, [pc, #-548]	; 3c5534 <_ZN6GSMain6updateEP12StateMachine+0x11bc>
  3c5754:	e59d0018 	ldr	r0, [sp, #24]
  3c5758:	e08f1001 	add	r1, pc, r1
  3c575c:	eb1b69d4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5760:	e51f1230 	ldr	r1, [pc, #-560]	; 3c5538 <_ZN6GSMain6updateEP12StateMachine+0x11c0>
  3c5764:	e08f1001 	add	r1, pc, r1
  3c5768:	e1a0b000 	mov	fp, r0
  3c576c:	e59d000c 	ldr	r0, [sp, #12]
  3c5770:	eb1b61ba 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3c5774:	e59d100c 	ldr	r1, [sp, #12]
  3c5778:	e1a0000b 	mov	r0, fp
  3c577c:	eb1b6561 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5780:	e59d000c 	ldr	r0, [sp, #12]
  3c5784:	eb1b64ae 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5788:	e51f1254 	ldr	r1, [pc, #-596]	; 3c553c <_ZN6GSMain6updateEP12StateMachine+0x11c4>
  3c578c:	e59d0018 	ldr	r0, [sp, #24]
  3c5790:	e08f1001 	add	r1, pc, r1
  3c5794:	eb1b69c6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5798:	e51f1260 	ldr	r1, [pc, #-608]	; 3c5540 <_ZN6GSMain6updateEP12StateMachine+0x11c8>
  3c579c:	e08f1001 	add	r1, pc, r1
  3c57a0:	e1a0b000 	mov	fp, r0
  3c57a4:	e59d0024 	ldr	r0, [sp, #36]
  3c57a8:	eb1b61ac 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3c57ac:	e59d1024 	ldr	r1, [sp, #36]
  3c57b0:	e1a0000b 	mov	r0, fp
  3c57b4:	eb1b6553 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c57b8:	e59d0024 	ldr	r0, [sp, #36]
  3c57bc:	eb1b64a0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c57c0:	e3a01007 	mov	r1, #7	; 0x7
  3c57c4:	e1a0000a 	mov	r0, sl
  3c57c8:	eb1b611c 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c57cc:	e51f1290 	ldr	r1, [pc, #-656]	; 3c5544 <_ZN6GSMain6updateEP12StateMachine+0x11cc>
  3c57d0:	e1a0000a 	mov	r0, sl
  3c57d4:	e08f1001 	add	r1, pc, r1
  3c57d8:	eb1b69b5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c57dc:	e2891098 	add	r1, r9, #152	; 0x98
  3c57e0:	e1a0b000 	mov	fp, r0
  3c57e4:	e59d002c 	ldr	r0, [sp, #44]
  3c57e8:	eb1b6276 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  3c57ec:	e1a0000b 	mov	r0, fp
  3c57f0:	e59d102c 	ldr	r1, [sp, #44]
  3c57f4:	eb1b6543 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c57f8:	e59d002c 	ldr	r0, [sp, #44]
  3c57fc:	eb1b6490 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5800:	e5b6b01c 	ldr	fp, [r6, #28]!
  3c5804:	e15b0006 	cmp	fp, r6
  3c5808:	0a00002d 	beq	3c58c4 <_ZN6GSMain6updateEP12StateMachine+0x154c>
  3c580c:	e59b3008 	ldr	r3, [fp, #8]
  3c5810:	e3530000 	cmp	r3, #0	; 0x0
  3c5814:	0a000010 	beq	3c585c <_ZN6GSMain6updateEP12StateMachine+0x14e4>
  3c5818:	e5931004 	ldr	r1, [r3, #4]
  3c581c:	e28d2e4e 	add	r2, sp, #1248	; 0x4e0
  3c5820:	e1a0000a 	mov	r0, sl
  3c5824:	e2822008 	add	r2, r2, #8	; 0x8
  3c5828:	e58d200c 	str	r2, [sp, #12]
  3c582c:	eb1b69a0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5830:	e59d103c 	ldr	r1, [sp, #60]
  3c5834:	e1a03000 	mov	r3, r0
  3c5838:	e59d000c 	ldr	r0, [sp, #12]
  3c583c:	e58d3004 	str	r3, [sp, #4]
  3c5840:	eb1b6132 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5844:	e59d3004 	ldr	r3, [sp, #4]
  3c5848:	e59d100c 	ldr	r1, [sp, #12]
  3c584c:	e1a00003 	mov	r0, r3
  3c5850:	eb1b652c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5854:	e59d000c 	ldr	r0, [sp, #12]
  3c5858:	eb1b6479 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c585c:	e15b0006 	cmp	fp, r6
  3c5860:	0a000017 	beq	3c58c4 <_ZN6GSMain6updateEP12StateMachine+0x154c>
  3c5864:	e59bb000 	ldr	fp, [fp]
  3c5868:	e156000b 	cmp	r6, fp
  3c586c:	01a0b006 	moveq	fp, r6
  3c5870:	0a000013 	beq	3c58c4 <_ZN6GSMain6updateEP12StateMachine+0x154c>
  3c5874:	e59b3008 	ldr	r3, [fp, #8]
  3c5878:	e3530000 	cmp	r3, #0	; 0x0
  3c587c:	0a000010 	beq	3c58c4 <_ZN6GSMain6updateEP12StateMachine+0x154c>
  3c5880:	e5931004 	ldr	r1, [r3, #4]
  3c5884:	e1a0000a 	mov	r0, sl
  3c5888:	e28d3e4d 	add	r3, sp, #1232	; 0x4d0
  3c588c:	e2833008 	add	r3, r3, #8	; 0x8
  3c5890:	e58d300c 	str	r3, [sp, #12]
  3c5894:	eb1b6986 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5898:	e1cd25d0 	ldrd	r2, [sp, #80]
  3c589c:	e1a01000 	mov	r1, r0
  3c58a0:	e59d000c 	ldr	r0, [sp, #12]
  3c58a4:	e58d1008 	str	r1, [sp, #8]
  3c58a8:	eb1b6130 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  3c58ac:	e59d1008 	ldr	r1, [sp, #8]
  3c58b0:	e1a00001 	mov	r0, r1
  3c58b4:	e59d100c 	ldr	r1, [sp, #12]
  3c58b8:	eb1b6512 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c58bc:	e59d000c 	ldr	r0, [sp, #12]
  3c58c0:	eb1b645f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c58c4:	e156000b 	cmp	r6, fp
  3c58c8:	0a0002b1 	beq	3c6394 <_ZN6GSMain6updateEP12StateMachine+0x201c>
  3c58cc:	e59bb000 	ldr	fp, [fp]
  3c58d0:	e156000b 	cmp	r6, fp
  3c58d4:	0a0002ae 	beq	3c6394 <_ZN6GSMain6updateEP12StateMachine+0x201c>
  3c58d8:	e59b3008 	ldr	r3, [fp, #8]
  3c58dc:	e3530000 	cmp	r3, #0	; 0x0
  3c58e0:	0a000010 	beq	3c5928 <_ZN6GSMain6updateEP12StateMachine+0x15b0>
  3c58e4:	e5931004 	ldr	r1, [r3, #4]
  3c58e8:	e28dcd13 	add	ip, sp, #1216	; 0x4c0
  3c58ec:	e1a0000a 	mov	r0, sl
  3c58f0:	e28cc008 	add	ip, ip, #8	; 0x8
  3c58f4:	e58dc00c 	str	ip, [sp, #12]
  3c58f8:	eb1b696d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c58fc:	ec532b18 	vmov	r2, r3, d8
  3c5900:	e1a01000 	mov	r1, r0
  3c5904:	e59d000c 	ldr	r0, [sp, #12]
  3c5908:	e58d1008 	str	r1, [sp, #8]
  3c590c:	eb1b6117 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  3c5910:	e59d1008 	ldr	r1, [sp, #8]
  3c5914:	e1a00001 	mov	r0, r1
  3c5918:	e59d100c 	ldr	r1, [sp, #12]
  3c591c:	eb1b64f9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5920:	e59d000c 	ldr	r0, [sp, #12]
  3c5924:	eb1b6446 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5928:	e156000b 	cmp	r6, fp
  3c592c:	0a000296 	beq	3c638c <_ZN6GSMain6updateEP12StateMachine+0x2014>
  3c5930:	e59bb000 	ldr	fp, [fp]
  3c5934:	e156000b 	cmp	r6, fp
  3c5938:	0a000293 	beq	3c638c <_ZN6GSMain6updateEP12StateMachine+0x2014>
  3c593c:	e59b3008 	ldr	r3, [fp, #8]
  3c5940:	e3530000 	cmp	r3, #0	; 0x0
  3c5944:	0a000010 	beq	3c598c <_ZN6GSMain6updateEP12StateMachine+0x1614>
  3c5948:	e5931004 	ldr	r1, [r3, #4]
  3c594c:	e28d2e4b 	add	r2, sp, #1200	; 0x4b0
  3c5950:	e1a0000a 	mov	r0, sl
  3c5954:	e2822008 	add	r2, r2, #8	; 0x8
  3c5958:	e58d200c 	str	r2, [sp, #12]
  3c595c:	eb1b6954 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5960:	e59d1048 	ldr	r1, [sp, #72]
  3c5964:	e1a03000 	mov	r3, r0
  3c5968:	e59d000c 	ldr	r0, [sp, #12]
  3c596c:	e58d3004 	str	r3, [sp, #4]
  3c5970:	eb1b60f2 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  3c5974:	e59d3004 	ldr	r3, [sp, #4]
  3c5978:	e59d100c 	ldr	r1, [sp, #12]
  3c597c:	e1a00003 	mov	r0, r3
  3c5980:	eb1b64e0 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5984:	e59d000c 	ldr	r0, [sp, #12]
  3c5988:	eb1b642d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c598c:	e156000b 	cmp	r6, fp
  3c5990:	0a00027b 	beq	3c6384 <_ZN6GSMain6updateEP12StateMachine+0x200c>
  3c5994:	e59bb000 	ldr	fp, [fp]
  3c5998:	e156000b 	cmp	r6, fp
  3c599c:	0a000278 	beq	3c6384 <_ZN6GSMain6updateEP12StateMachine+0x200c>
  3c59a0:	e59b3008 	ldr	r3, [fp, #8]
  3c59a4:	e3530000 	cmp	r3, #0	; 0x0
  3c59a8:	0a000010 	beq	3c59f0 <_ZN6GSMain6updateEP12StateMachine+0x1678>
  3c59ac:	e5931004 	ldr	r1, [r3, #4]
  3c59b0:	e1a0000a 	mov	r0, sl
  3c59b4:	e28d3e4a 	add	r3, sp, #1184	; 0x4a0
  3c59b8:	e2833008 	add	r3, r3, #8	; 0x8
  3c59bc:	e58d300c 	str	r3, [sp, #12]
  3c59c0:	eb1b693b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c59c4:	e59d1040 	ldr	r1, [sp, #64]
  3c59c8:	e1a03000 	mov	r3, r0
  3c59cc:	e59d000c 	ldr	r0, [sp, #12]
  3c59d0:	e58d3004 	str	r3, [sp, #4]
  3c59d4:	eb1b60d9 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  3c59d8:	e59d3004 	ldr	r3, [sp, #4]
  3c59dc:	e59d100c 	ldr	r1, [sp, #12]
  3c59e0:	e1a00003 	mov	r0, r3
  3c59e4:	eb1b64c7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c59e8:	e59d000c 	ldr	r0, [sp, #12]
  3c59ec:	eb1b6414 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c59f0:	e156000b 	cmp	r6, fp
  3c59f4:	0a000260 	beq	3c637c <_ZN6GSMain6updateEP12StateMachine+0x2004>
  3c59f8:	e59bb000 	ldr	fp, [fp]
  3c59fc:	e156000b 	cmp	r6, fp
  3c5a00:	0a00025d 	beq	3c637c <_ZN6GSMain6updateEP12StateMachine+0x2004>
  3c5a04:	e59b3008 	ldr	r3, [fp, #8]
  3c5a08:	e3530000 	cmp	r3, #0	; 0x0
  3c5a0c:	0a000010 	beq	3c5a54 <_ZN6GSMain6updateEP12StateMachine+0x16dc>
  3c5a10:	e5931004 	ldr	r1, [r3, #4]
  3c5a14:	e28dce49 	add	ip, sp, #1168	; 0x490
  3c5a18:	e1a0000a 	mov	r0, sl
  3c5a1c:	e28cc008 	add	ip, ip, #8	; 0x8
  3c5a20:	e58dc00c 	str	ip, [sp, #12]
  3c5a24:	eb1b6922 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5a28:	e59d1010 	ldr	r1, [sp, #16]
  3c5a2c:	e1a03000 	mov	r3, r0
  3c5a30:	e59d000c 	ldr	r0, [sp, #12]
  3c5a34:	e58d3004 	str	r3, [sp, #4]
  3c5a38:	eb1b61e2 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  3c5a3c:	e59d3004 	ldr	r3, [sp, #4]
  3c5a40:	e59d100c 	ldr	r1, [sp, #12]
  3c5a44:	e1a00003 	mov	r0, r3
  3c5a48:	eb1b64ae 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5a4c:	e59d000c 	ldr	r0, [sp, #12]
  3c5a50:	eb1b63fb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5a54:	e156000b 	cmp	r6, fp
  3c5a58:	0a00025d 	beq	3c63d4 <_ZN6GSMain6updateEP12StateMachine+0x205c>
  3c5a5c:	e59bb000 	ldr	fp, [fp]
  3c5a60:	e156000b 	cmp	r6, fp
  3c5a64:	0a00025a 	beq	3c63d4 <_ZN6GSMain6updateEP12StateMachine+0x205c>
  3c5a68:	e59b3008 	ldr	r3, [fp, #8]
  3c5a6c:	e3530000 	cmp	r3, #0	; 0x0
  3c5a70:	0a000010 	beq	3c5ab8 <_ZN6GSMain6updateEP12StateMachine+0x1740>
  3c5a74:	e5931004 	ldr	r1, [r3, #4]
  3c5a78:	e28d2d12 	add	r2, sp, #1152	; 0x480
  3c5a7c:	e1a0000a 	mov	r0, sl
  3c5a80:	e2822008 	add	r2, r2, #8	; 0x8
  3c5a84:	e58d200c 	str	r2, [sp, #12]
  3c5a88:	eb1b6909 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5a8c:	e59d1038 	ldr	r1, [sp, #56]
  3c5a90:	e1a03000 	mov	r3, r0
  3c5a94:	e59d000c 	ldr	r0, [sp, #12]
  3c5a98:	e58d3004 	str	r3, [sp, #4]
  3c5a9c:	eb1b609b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5aa0:	e59d3004 	ldr	r3, [sp, #4]
  3c5aa4:	e59d100c 	ldr	r1, [sp, #12]
  3c5aa8:	e1a00003 	mov	r0, r3
  3c5aac:	eb1b6495 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5ab0:	e59d000c 	ldr	r0, [sp, #12]
  3c5ab4:	eb1b63e2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5ab8:	e156000b 	cmp	r6, fp
  3c5abc:	0a000242 	beq	3c63cc <_ZN6GSMain6updateEP12StateMachine+0x2054>
  3c5ac0:	e59bb000 	ldr	fp, [fp]
  3c5ac4:	e156000b 	cmp	r6, fp
  3c5ac8:	0a00023f 	beq	3c63cc <_ZN6GSMain6updateEP12StateMachine+0x2054>
  3c5acc:	e59b3008 	ldr	r3, [fp, #8]
  3c5ad0:	e3530000 	cmp	r3, #0	; 0x0
  3c5ad4:	0a000010 	beq	3c5b1c <_ZN6GSMain6updateEP12StateMachine+0x17a4>
  3c5ad8:	e5931004 	ldr	r1, [r3, #4]
  3c5adc:	e1a0000a 	mov	r0, sl
  3c5ae0:	e28d3e47 	add	r3, sp, #1136	; 0x470
  3c5ae4:	e2833008 	add	r3, r3, #8	; 0x8
  3c5ae8:	e58d300c 	str	r3, [sp, #12]
  3c5aec:	eb1b68f0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5af0:	e3a01000 	mov	r1, #0	; 0x0
  3c5af4:	e1a03000 	mov	r3, r0
  3c5af8:	e59d000c 	ldr	r0, [sp, #12]
  3c5afc:	e58d3004 	str	r3, [sp, #4]
  3c5b00:	eb1b6082 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5b04:	e59d3004 	ldr	r3, [sp, #4]
  3c5b08:	e59d100c 	ldr	r1, [sp, #12]
  3c5b0c:	e1a00003 	mov	r0, r3
  3c5b10:	eb1b647c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5b14:	e59d000c 	ldr	r0, [sp, #12]
  3c5b18:	eb1b63c9 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5b1c:	e156000b 	cmp	r6, fp
  3c5b20:	0a000227 	beq	3c63c4 <_ZN6GSMain6updateEP12StateMachine+0x204c>
  3c5b24:	e59bb000 	ldr	fp, [fp]
  3c5b28:	e156000b 	cmp	r6, fp
  3c5b2c:	0a000224 	beq	3c63c4 <_ZN6GSMain6updateEP12StateMachine+0x204c>
  3c5b30:	e59b3008 	ldr	r3, [fp, #8]
  3c5b34:	e3530000 	cmp	r3, #0	; 0x0
  3c5b38:	0a000010 	beq	3c5b80 <_ZN6GSMain6updateEP12StateMachine+0x1808>
  3c5b3c:	e5931004 	ldr	r1, [r3, #4]
  3c5b40:	e28dce46 	add	ip, sp, #1120	; 0x460
  3c5b44:	e1a0000a 	mov	r0, sl
  3c5b48:	e28cc008 	add	ip, ip, #8	; 0x8
  3c5b4c:	e58dc00c 	str	ip, [sp, #12]
  3c5b50:	eb1b68d7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5b54:	e3a01000 	mov	r1, #0	; 0x0
  3c5b58:	e1a03000 	mov	r3, r0
  3c5b5c:	e59d000c 	ldr	r0, [sp, #12]
  3c5b60:	e58d3004 	str	r3, [sp, #4]
  3c5b64:	eb1b6069 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5b68:	e59d3004 	ldr	r3, [sp, #4]
  3c5b6c:	e59d100c 	ldr	r1, [sp, #12]
  3c5b70:	e1a00003 	mov	r0, r3
  3c5b74:	eb1b6463 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5b78:	e59d000c 	ldr	r0, [sp, #12]
  3c5b7c:	eb1b63b0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5b80:	e156000b 	cmp	r6, fp
  3c5b84:	0a00020c 	beq	3c63bc <_ZN6GSMain6updateEP12StateMachine+0x2044>
  3c5b88:	e59bb000 	ldr	fp, [fp]
  3c5b8c:	e156000b 	cmp	r6, fp
  3c5b90:	0a000209 	beq	3c63bc <_ZN6GSMain6updateEP12StateMachine+0x2044>
  3c5b94:	e59b3008 	ldr	r3, [fp, #8]
  3c5b98:	e3530000 	cmp	r3, #0	; 0x0
  3c5b9c:	0a000010 	beq	3c5be4 <_ZN6GSMain6updateEP12StateMachine+0x186c>
  3c5ba0:	e5931004 	ldr	r1, [r3, #4]
  3c5ba4:	e28d2e45 	add	r2, sp, #1104	; 0x450
  3c5ba8:	e1a0000a 	mov	r0, sl
  3c5bac:	e2822008 	add	r2, r2, #8	; 0x8
  3c5bb0:	e58d200c 	str	r2, [sp, #12]
  3c5bb4:	eb1b68be 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5bb8:	e3a01000 	mov	r1, #0	; 0x0
  3c5bbc:	e1a03000 	mov	r3, r0
  3c5bc0:	e59d000c 	ldr	r0, [sp, #12]
  3c5bc4:	e58d3004 	str	r3, [sp, #4]
  3c5bc8:	eb1b6050 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5bcc:	e59d3004 	ldr	r3, [sp, #4]
  3c5bd0:	e59d100c 	ldr	r1, [sp, #12]
  3c5bd4:	e1a00003 	mov	r0, r3
  3c5bd8:	eb1b644a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5bdc:	e59d000c 	ldr	r0, [sp, #12]
  3c5be0:	eb1b6397 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5be4:	e156000b 	cmp	r6, fp
  3c5be8:	0a0001f1 	beq	3c63b4 <_ZN6GSMain6updateEP12StateMachine+0x203c>
  3c5bec:	e59bb000 	ldr	fp, [fp]
  3c5bf0:	e156000b 	cmp	r6, fp
  3c5bf4:	0a0001ee 	beq	3c63b4 <_ZN6GSMain6updateEP12StateMachine+0x203c>
  3c5bf8:	e59b3008 	ldr	r3, [fp, #8]
  3c5bfc:	e3530000 	cmp	r3, #0	; 0x0
  3c5c00:	0a000010 	beq	3c5c48 <_ZN6GSMain6updateEP12StateMachine+0x18d0>
  3c5c04:	e5931004 	ldr	r1, [r3, #4]
  3c5c08:	e1a0000a 	mov	r0, sl
  3c5c0c:	e28d3d11 	add	r3, sp, #1088	; 0x440
  3c5c10:	e2833008 	add	r3, r3, #8	; 0x8
  3c5c14:	e58d300c 	str	r3, [sp, #12]
  3c5c18:	eb1b68a5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5c1c:	e3a01000 	mov	r1, #0	; 0x0
  3c5c20:	e1a03000 	mov	r3, r0
  3c5c24:	e59d000c 	ldr	r0, [sp, #12]
  3c5c28:	e58d3004 	str	r3, [sp, #4]
  3c5c2c:	eb1b6037 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5c30:	e59d3004 	ldr	r3, [sp, #4]
  3c5c34:	e59d100c 	ldr	r1, [sp, #12]
  3c5c38:	e1a00003 	mov	r0, r3
  3c5c3c:	eb1b6431 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5c40:	e59d000c 	ldr	r0, [sp, #12]
  3c5c44:	eb1b637e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5c48:	e156000b 	cmp	r6, fp
  3c5c4c:	0a0001d6 	beq	3c63ac <_ZN6GSMain6updateEP12StateMachine+0x2034>
  3c5c50:	e59bb000 	ldr	fp, [fp]
  3c5c54:	e156000b 	cmp	r6, fp
  3c5c58:	0a0001d3 	beq	3c63ac <_ZN6GSMain6updateEP12StateMachine+0x2034>
  3c5c5c:	e59b3008 	ldr	r3, [fp, #8]
  3c5c60:	e3530000 	cmp	r3, #0	; 0x0
  3c5c64:	0a000010 	beq	3c5cac <_ZN6GSMain6updateEP12StateMachine+0x1934>
  3c5c68:	e5931004 	ldr	r1, [r3, #4]
  3c5c6c:	e28dce43 	add	ip, sp, #1072	; 0x430
  3c5c70:	e1a0000a 	mov	r0, sl
  3c5c74:	e28cc008 	add	ip, ip, #8	; 0x8
  3c5c78:	e58dc00c 	str	ip, [sp, #12]
  3c5c7c:	eb1b688c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5c80:	e3a01000 	mov	r1, #0	; 0x0
  3c5c84:	e1a03000 	mov	r3, r0
  3c5c88:	e59d000c 	ldr	r0, [sp, #12]
  3c5c8c:	e58d3004 	str	r3, [sp, #4]
  3c5c90:	eb1b601e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5c94:	e59d3004 	ldr	r3, [sp, #4]
  3c5c98:	e59d100c 	ldr	r1, [sp, #12]
  3c5c9c:	e1a00003 	mov	r0, r3
  3c5ca0:	eb1b6418 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5ca4:	e59d000c 	ldr	r0, [sp, #12]
  3c5ca8:	eb1b6365 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5cac:	e156000b 	cmp	r6, fp
  3c5cb0:	0a0001bb 	beq	3c63a4 <_ZN6GSMain6updateEP12StateMachine+0x202c>
  3c5cb4:	e59bb000 	ldr	fp, [fp]
  3c5cb8:	e156000b 	cmp	r6, fp
  3c5cbc:	0a0001b8 	beq	3c63a4 <_ZN6GSMain6updateEP12StateMachine+0x202c>
  3c5cc0:	e59b3008 	ldr	r3, [fp, #8]
  3c5cc4:	e3530000 	cmp	r3, #0	; 0x0
  3c5cc8:	0a000010 	beq	3c5d10 <_ZN6GSMain6updateEP12StateMachine+0x1998>
  3c5ccc:	e5931004 	ldr	r1, [r3, #4]
  3c5cd0:	e28d2e42 	add	r2, sp, #1056	; 0x420
  3c5cd4:	e1a0000a 	mov	r0, sl
  3c5cd8:	e2822008 	add	r2, r2, #8	; 0x8
  3c5cdc:	e58d200c 	str	r2, [sp, #12]
  3c5ce0:	eb1b6873 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5ce4:	e3a01000 	mov	r1, #0	; 0x0
  3c5ce8:	e1a03000 	mov	r3, r0
  3c5cec:	e59d000c 	ldr	r0, [sp, #12]
  3c5cf0:	e58d3004 	str	r3, [sp, #4]
  3c5cf4:	eb1b6005 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5cf8:	e59d3004 	ldr	r3, [sp, #4]
  3c5cfc:	e59d100c 	ldr	r1, [sp, #12]
  3c5d00:	e1a00003 	mov	r0, r3
  3c5d04:	eb1b63ff 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5d08:	e59d000c 	ldr	r0, [sp, #12]
  3c5d0c:	eb1b634c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5d10:	e156000b 	cmp	r6, fp
  3c5d14:	0a0001a0 	beq	3c639c <_ZN6GSMain6updateEP12StateMachine+0x2024>
  3c5d18:	e59bb000 	ldr	fp, [fp]
  3c5d1c:	e156000b 	cmp	r6, fp
  3c5d20:	0a00019d 	beq	3c639c <_ZN6GSMain6updateEP12StateMachine+0x2024>
  3c5d24:	e59b3008 	ldr	r3, [fp, #8]
  3c5d28:	e3530000 	cmp	r3, #0	; 0x0
  3c5d2c:	0a000010 	beq	3c5d74 <_ZN6GSMain6updateEP12StateMachine+0x19fc>
  3c5d30:	e5931004 	ldr	r1, [r3, #4]
  3c5d34:	e1a0000a 	mov	r0, sl
  3c5d38:	e28d3e41 	add	r3, sp, #1040	; 0x410
  3c5d3c:	e2833008 	add	r3, r3, #8	; 0x8
  3c5d40:	e58d300c 	str	r3, [sp, #12]
  3c5d44:	eb1b685a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5d48:	e3a01000 	mov	r1, #0	; 0x0
  3c5d4c:	e1a03000 	mov	r3, r0
  3c5d50:	e59d000c 	ldr	r0, [sp, #12]
  3c5d54:	e58d3004 	str	r3, [sp, #4]
  3c5d58:	eb1b5fec 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5d5c:	e59d3004 	ldr	r3, [sp, #4]
  3c5d60:	e59d100c 	ldr	r1, [sp, #12]
  3c5d64:	e1a00003 	mov	r0, r3
  3c5d68:	eb1b63e6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5d6c:	e59d000c 	ldr	r0, [sp, #12]
  3c5d70:	eb1b6333 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5d74:	e156000b 	cmp	r6, fp
  3c5d78:	0a000179 	beq	3c6364 <_ZN6GSMain6updateEP12StateMachine+0x1fec>
  3c5d7c:	e59bb000 	ldr	fp, [fp]
  3c5d80:	e156000b 	cmp	r6, fp
  3c5d84:	0a000176 	beq	3c6364 <_ZN6GSMain6updateEP12StateMachine+0x1fec>
  3c5d88:	e59b3008 	ldr	r3, [fp, #8]
  3c5d8c:	e3530000 	cmp	r3, #0	; 0x0
  3c5d90:	0a000010 	beq	3c5dd8 <_ZN6GSMain6updateEP12StateMachine+0x1a60>
  3c5d94:	e5931004 	ldr	r1, [r3, #4]
  3c5d98:	e28dcb01 	add	ip, sp, #1024	; 0x400
  3c5d9c:	e1a0000a 	mov	r0, sl
  3c5da0:	e28cc008 	add	ip, ip, #8	; 0x8
  3c5da4:	e58dc00c 	str	ip, [sp, #12]
  3c5da8:	eb1b6841 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5dac:	e3a01000 	mov	r1, #0	; 0x0
  3c5db0:	e1a03000 	mov	r3, r0
  3c5db4:	e59d000c 	ldr	r0, [sp, #12]
  3c5db8:	e58d3004 	str	r3, [sp, #4]
  3c5dbc:	eb1b5fd3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5dc0:	e59d3004 	ldr	r3, [sp, #4]
  3c5dc4:	e59d100c 	ldr	r1, [sp, #12]
  3c5dc8:	e1a00003 	mov	r0, r3
  3c5dcc:	eb1b63cd 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5dd0:	e59d000c 	ldr	r0, [sp, #12]
  3c5dd4:	eb1b631a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5dd8:	e156000b 	cmp	r6, fp
  3c5ddc:	0a00015e 	beq	3c635c <_ZN6GSMain6updateEP12StateMachine+0x1fe4>
  3c5de0:	e59bb000 	ldr	fp, [fp]
  3c5de4:	e156000b 	cmp	r6, fp
  3c5de8:	0a00015b 	beq	3c635c <_ZN6GSMain6updateEP12StateMachine+0x1fe4>
  3c5dec:	e59b3008 	ldr	r3, [fp, #8]
  3c5df0:	e3530000 	cmp	r3, #0	; 0x0
  3c5df4:	0a00000f 	beq	3c5e38 <_ZN6GSMain6updateEP12StateMachine+0x1ac0>
  3c5df8:	e5931004 	ldr	r1, [r3, #4]
  3c5dfc:	e1a0000a 	mov	r0, sl
  3c5e00:	e28d2ffe 	add	r2, sp, #1016	; 0x3f8
  3c5e04:	e58d200c 	str	r2, [sp, #12]
  3c5e08:	eb1b6829 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5e0c:	e3a01000 	mov	r1, #0	; 0x0
  3c5e10:	e1a03000 	mov	r3, r0
  3c5e14:	e59d000c 	ldr	r0, [sp, #12]
  3c5e18:	e58d3004 	str	r3, [sp, #4]
  3c5e1c:	eb1b5fbb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5e20:	e59d3004 	ldr	r3, [sp, #4]
  3c5e24:	e59d100c 	ldr	r1, [sp, #12]
  3c5e28:	e1a00003 	mov	r0, r3
  3c5e2c:	eb1b63b5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5e30:	e59d000c 	ldr	r0, [sp, #12]
  3c5e34:	eb1b6302 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5e38:	e156000b 	cmp	r6, fp
  3c5e3c:	0a000144 	beq	3c6354 <_ZN6GSMain6updateEP12StateMachine+0x1fdc>
  3c5e40:	e59bb000 	ldr	fp, [fp]
  3c5e44:	e156000b 	cmp	r6, fp
  3c5e48:	0a000141 	beq	3c6354 <_ZN6GSMain6updateEP12StateMachine+0x1fdc>
  3c5e4c:	e59b3008 	ldr	r3, [fp, #8]
  3c5e50:	e3530000 	cmp	r3, #0	; 0x0
  3c5e54:	0a00000f 	beq	3c5e98 <_ZN6GSMain6updateEP12StateMachine+0x1b20>
  3c5e58:	e5931004 	ldr	r1, [r3, #4]
  3c5e5c:	e1a0000a 	mov	r0, sl
  3c5e60:	e28d3ffa 	add	r3, sp, #1000	; 0x3e8
  3c5e64:	e58d300c 	str	r3, [sp, #12]
  3c5e68:	eb1b6811 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5e6c:	e3a01000 	mov	r1, #0	; 0x0
  3c5e70:	e1a03000 	mov	r3, r0
  3c5e74:	e59d000c 	ldr	r0, [sp, #12]
  3c5e78:	e58d3004 	str	r3, [sp, #4]
  3c5e7c:	eb1b5fa3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5e80:	e59d3004 	ldr	r3, [sp, #4]
  3c5e84:	e59d100c 	ldr	r1, [sp, #12]
  3c5e88:	e1a00003 	mov	r0, r3
  3c5e8c:	eb1b639d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5e90:	e59d000c 	ldr	r0, [sp, #12]
  3c5e94:	eb1b62ea 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5e98:	e156000b 	cmp	r6, fp
  3c5e9c:	0a00012a 	beq	3c634c <_ZN6GSMain6updateEP12StateMachine+0x1fd4>
  3c5ea0:	e59bb000 	ldr	fp, [fp]
  3c5ea4:	e156000b 	cmp	r6, fp
  3c5ea8:	0a000127 	beq	3c634c <_ZN6GSMain6updateEP12StateMachine+0x1fd4>
  3c5eac:	e59b3008 	ldr	r3, [fp, #8]
  3c5eb0:	e3530000 	cmp	r3, #0	; 0x0
  3c5eb4:	0a00000f 	beq	3c5ef8 <_ZN6GSMain6updateEP12StateMachine+0x1b80>
  3c5eb8:	e5931004 	ldr	r1, [r3, #4]
  3c5ebc:	e1a0000a 	mov	r0, sl
  3c5ec0:	e28dcff6 	add	ip, sp, #984	; 0x3d8
  3c5ec4:	e58dc00c 	str	ip, [sp, #12]
  3c5ec8:	eb1b67f9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5ecc:	e3a01000 	mov	r1, #0	; 0x0
  3c5ed0:	e1a03000 	mov	r3, r0
  3c5ed4:	e59d000c 	ldr	r0, [sp, #12]
  3c5ed8:	e58d3004 	str	r3, [sp, #4]
  3c5edc:	eb1b5f8b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5ee0:	e59d3004 	ldr	r3, [sp, #4]
  3c5ee4:	e59d100c 	ldr	r1, [sp, #12]
  3c5ee8:	e1a00003 	mov	r0, r3
  3c5eec:	eb1b6385 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5ef0:	e59d000c 	ldr	r0, [sp, #12]
  3c5ef4:	eb1b62d2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5ef8:	e156000b 	cmp	r6, fp
  3c5efc:	0a00011c 	beq	3c6374 <_ZN6GSMain6updateEP12StateMachine+0x1ffc>
  3c5f00:	e59bb000 	ldr	fp, [fp]
  3c5f04:	e156000b 	cmp	r6, fp
  3c5f08:	0a000119 	beq	3c6374 <_ZN6GSMain6updateEP12StateMachine+0x1ffc>
  3c5f0c:	e59b3008 	ldr	r3, [fp, #8]
  3c5f10:	e3530000 	cmp	r3, #0	; 0x0
  3c5f14:	0a00000f 	beq	3c5f58 <_ZN6GSMain6updateEP12StateMachine+0x1be0>
  3c5f18:	e5931004 	ldr	r1, [r3, #4]
  3c5f1c:	e1a0000a 	mov	r0, sl
  3c5f20:	e28d2ff2 	add	r2, sp, #968	; 0x3c8
  3c5f24:	e58d200c 	str	r2, [sp, #12]
  3c5f28:	eb1b67e1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5f2c:	e3a01000 	mov	r1, #0	; 0x0
  3c5f30:	e1a03000 	mov	r3, r0
  3c5f34:	e59d000c 	ldr	r0, [sp, #12]
  3c5f38:	e58d3004 	str	r3, [sp, #4]
  3c5f3c:	eb1b5f73 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5f40:	e59d3004 	ldr	r3, [sp, #4]
  3c5f44:	e59d100c 	ldr	r1, [sp, #12]
  3c5f48:	e1a00003 	mov	r0, r3
  3c5f4c:	eb1b636d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5f50:	e59d000c 	ldr	r0, [sp, #12]
  3c5f54:	eb1b62ba 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5f58:	e156000b 	cmp	r6, fp
  3c5f5c:	0a000012 	beq	3c5fac <_ZN6GSMain6updateEP12StateMachine+0x1c34>
  3c5f60:	e59b3000 	ldr	r3, [fp]
  3c5f64:	e1560003 	cmp	r6, r3
  3c5f68:	0a00000f 	beq	3c5fac <_ZN6GSMain6updateEP12StateMachine+0x1c34>
  3c5f6c:	e5933008 	ldr	r3, [r3, #8]
  3c5f70:	e3530000 	cmp	r3, #0	; 0x0
  3c5f74:	0a00000c 	beq	3c5fac <_ZN6GSMain6updateEP12StateMachine+0x1c34>
  3c5f78:	e5931004 	ldr	r1, [r3, #4]
  3c5f7c:	e1a0000a 	mov	r0, sl
  3c5f80:	eb1b67cb 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5f84:	e28d6fee 	add	r6, sp, #952	; 0x3b8
  3c5f88:	e3a01000 	mov	r1, #0	; 0x0
  3c5f8c:	e1a0b000 	mov	fp, r0
  3c5f90:	e1a00006 	mov	r0, r6
  3c5f94:	eb1b5f5d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c5f98:	e1a0000b 	mov	r0, fp
  3c5f9c:	e1a01006 	mov	r1, r6
  3c5fa0:	eb1b6358 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5fa4:	e1a00006 	mov	r0, r6
  3c5fa8:	eb1b62a5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c5fac:	e51f1a6c 	ldr	r1, [pc, #-2668]	; 3c5548 <_ZN6GSMain6updateEP12StateMachine+0x11d0>
  3c5fb0:	e59d0018 	ldr	r0, [sp, #24]
  3c5fb4:	e08f1001 	add	r1, pc, r1
  3c5fb8:	eb1b67bd 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c5fbc:	e1a0100a 	mov	r1, sl
  3c5fc0:	eb1b6350 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c5fc4:	e59d1018 	ldr	r1, [sp, #24]
  3c5fc8:	e59d0020 	ldr	r0, [sp, #32]
  3c5fcc:	eb1b82a4 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3c5fd0:	e3a0000c 	mov	r0, #12	; 0xc
  3c5fd4:	ebff19a0 	bl	38c65c <_Znwj>
  3c5fd8:	e51f2a94 	ldr	r2, [pc, #-2708]	; 3c554c <_ZN6GSMain6updateEP12StateMachine+0x11d4>
  3c5fdc:	e51f1a94 	ldr	r1, [pc, #-2708]	; 3c5550 <_ZN6GSMain6updateEP12StateMachine+0x11d8>
  3c5fe0:	e3a0c000 	mov	ip, #0	; 0x0
  3c5fe4:	e7942002 	ldr	r2, [r4, r2]
  3c5fe8:	e08f1001 	add	r1, pc, r1
  3c5fec:	e282200c 	add	r2, r2, #12	; 0xc
  3c5ff0:	e1a03000 	mov	r3, r0
  3c5ff4:	e59d0034 	ldr	r0, [sp, #52]
  3c5ff8:	e583c004 	str	ip, [r3, #4]
  3c5ffc:	e583c000 	str	ip, [r3]
  3c6000:	e5832008 	str	r2, [r3, #8]
  3c6004:	e58d3580 	str	r3, [sp, #1408]
  3c6008:	eb1aa2c8 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  3c600c:	e51f1ac0 	ldr	r1, [pc, #-2752]	; 3c5554 <_ZN6GSMain6updateEP12StateMachine+0x11dc>
  3c6010:	e08f1001 	add	r1, pc, r1
  3c6014:	e5906004 	ldr	r6, [r0, #4]
  3c6018:	e1a00006 	mov	r0, r6
  3c601c:	ebfeaa85 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c6020:	e3500000 	cmp	r0, #0	; 0x0
  3c6024:	0a0000c0 	beq	3c632c <_ZN6GSMain6updateEP12StateMachine+0x1fb4>
  3c6028:	e51f1ad8 	ldr	r1, [pc, #-2776]	; 3c5558 <_ZN6GSMain6updateEP12StateMachine+0x11e0>
  3c602c:	e1a00006 	mov	r0, r6
  3c6030:	e08f1001 	add	r1, pc, r1
  3c6034:	ebfeaa7f 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3c6038:	e3500000 	cmp	r0, #0	; 0x0
  3c603c:	0a0000ba 	beq	3c632c <_ZN6GSMain6updateEP12StateMachine+0x1fb4>
  3c6040:	e59d3580 	ldr	r3, [sp, #1408]
  3c6044:	e3a02001 	mov	r2, #1	; 0x1
  3c6048:	e5832004 	str	r2, [r3, #4]
  3c604c:	e59d3580 	ldr	r3, [sp, #1408]
  3c6050:	e59d257c 	ldr	r2, [sp, #1404]
  3c6054:	e5832000 	str	r2, [r3]
  3c6058:	e59d3580 	ldr	r3, [sp, #1408]
  3c605c:	e5933004 	ldr	r3, [r3, #4]
  3c6060:	e3530002 	cmp	r3, #2	; 0x2
  3c6064:	0a000140 	beq	3c656c <_ZN6GSMain6updateEP12StateMachine+0x21f4>
  3c6068:	e5d93120 	ldrb	r3, [r9, #288]
  3c606c:	e3530000 	cmp	r3, #0	; 0x0
  3c6070:	0a000074 	beq	3c6248 <_ZN6GSMain6updateEP12StateMachine+0x1ed0>
  3c6074:	e28d6e53 	add	r6, sp, #1328	; 0x530
  3c6078:	e3a01000 	mov	r1, #0	; 0x0
  3c607c:	e2866008 	add	r6, r6, #8	; 0x8
  3c6080:	e28dbfe6 	add	fp, sp, #920	; 0x398
  3c6084:	e1a00006 	mov	r0, r6
  3c6088:	eb1b5eec 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3c608c:	e51f1b38 	ldr	r1, [pc, #-2872]	; 3c555c <_ZN6GSMain6updateEP12StateMachine+0x11e4>
  3c6090:	e1a00006 	mov	r0, r6
  3c6094:	e28dcfe2 	add	ip, sp, #904	; 0x388
  3c6098:	e08f1001 	add	r1, pc, r1
  3c609c:	e28d2fde 	add	r2, sp, #888	; 0x378
  3c60a0:	e58dc00c 	str	ip, [sp, #12]
  3c60a4:	e58d2024 	str	r2, [sp, #36]
  3c60a8:	eb1b6781 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c60ac:	e28d3fda 	add	r3, sp, #872	; 0x368
  3c60b0:	e58d302c 	str	r3, [sp, #44]
  3c60b4:	e28d3fd2 	add	r3, sp, #840	; 0x348
  3c60b8:	e58d3038 	str	r3, [sp, #56]
  3c60bc:	e59d3580 	ldr	r3, [sp, #1408]
  3c60c0:	e28dcfd6 	add	ip, sp, #856	; 0x358
  3c60c4:	e58dc034 	str	ip, [sp, #52]
  3c60c8:	e5931004 	ldr	r1, [r3, #4]
  3c60cc:	e1a02000 	mov	r2, r0
  3c60d0:	e1a0000b 	mov	r0, fp
  3c60d4:	e58d2008 	str	r2, [sp, #8]
  3c60d8:	eb1b5f0c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c60dc:	e59d2008 	ldr	r2, [sp, #8]
  3c60e0:	e1a0100b 	mov	r1, fp
  3c60e4:	e1a00002 	mov	r0, r2
  3c60e8:	eb1b6306 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c60ec:	e1a0000b 	mov	r0, fp
  3c60f0:	eb1b6253 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c60f4:	e51f1b9c 	ldr	r1, [pc, #-2972]	; 3c5560 <_ZN6GSMain6updateEP12StateMachine+0x11e8>
  3c60f8:	e1a00006 	mov	r0, r6
  3c60fc:	e08f1001 	add	r1, pc, r1
  3c6100:	eb1b676b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c6104:	e59d1018 	ldr	r1, [sp, #24]
  3c6108:	eb1b62fe 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c610c:	e51f1bb0 	ldr	r1, [pc, #-2992]	; 3c5564 <_ZN6GSMain6updateEP12StateMachine+0x11ec>
  3c6110:	e1a00006 	mov	r0, r6
  3c6114:	e08f1001 	add	r1, pc, r1
  3c6118:	eb1b6765 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c611c:	e51f3bbc 	ldr	r3, [pc, #-3004]	; 3c5568 <_ZN6GSMain6updateEP12StateMachine+0x11f0>
  3c6120:	e7943003 	ldr	r3, [r4, r3]
  3c6124:	e5931000 	ldr	r1, [r3]
  3c6128:	e1a0b000 	mov	fp, r0
  3c612c:	e59d000c 	ldr	r0, [sp, #12]
  3c6130:	eb1b5ef6 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c6134:	e59d100c 	ldr	r1, [sp, #12]
  3c6138:	e1a0000b 	mov	r0, fp
  3c613c:	eb1b62f1 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c6140:	e59d000c 	ldr	r0, [sp, #12]
  3c6144:	eb1b623e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c6148:	e51f1be4 	ldr	r1, [pc, #-3044]	; 3c556c <_ZN6GSMain6updateEP12StateMachine+0x11f4>
  3c614c:	e1a00006 	mov	r0, r6
  3c6150:	e08f1001 	add	r1, pc, r1
  3c6154:	eb1b6756 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c6158:	e599108c 	ldr	r1, [r9, #140]
  3c615c:	e1a0b000 	mov	fp, r0
  3c6160:	e59d0024 	ldr	r0, [sp, #36]
  3c6164:	eb1b5ee9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c6168:	e59d1024 	ldr	r1, [sp, #36]
  3c616c:	e1a0000b 	mov	r0, fp
  3c6170:	eb1b62e4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c6174:	e59d0024 	ldr	r0, [sp, #36]
  3c6178:	eb1b6231 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c617c:	e51f1c14 	ldr	r1, [pc, #-3092]	; 3c5570 <_ZN6GSMain6updateEP12StateMachine+0x11f8>
  3c6180:	e1a00006 	mov	r0, r6
  3c6184:	e08f1001 	add	r1, pc, r1
  3c6188:	eb1b6749 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c618c:	e1a0b000 	mov	fp, r0
  3c6190:	e2890008 	add	r0, r9, #8	; 0x8
  3c6194:	eb00fcde 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  3c6198:	e1a01000 	mov	r1, r0
  3c619c:	e59d002c 	ldr	r0, [sp, #44]
  3c61a0:	eb1b5eda 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c61a4:	e59d102c 	ldr	r1, [sp, #44]
  3c61a8:	e1a0000b 	mov	r0, fp
  3c61ac:	eb1b62d5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c61b0:	e59d002c 	ldr	r0, [sp, #44]
  3c61b4:	eb1b6222 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c61b8:	e51f1c4c 	ldr	r1, [pc, #-3148]	; 3c5574 <_ZN6GSMain6updateEP12StateMachine+0x11fc>
  3c61bc:	e1a00006 	mov	r0, r6
  3c61c0:	e08f1001 	add	r1, pc, r1
  3c61c4:	eb1b673a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c61c8:	e1a0b000 	mov	fp, r0
  3c61cc:	e2890014 	add	r0, r9, #20	; 0x14
  3c61d0:	eb00fccf 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  3c61d4:	e1a01000 	mov	r1, r0
  3c61d8:	e59d0034 	ldr	r0, [sp, #52]
  3c61dc:	eb1b5ecb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c61e0:	e59d1034 	ldr	r1, [sp, #52]
  3c61e4:	e1a0000b 	mov	r0, fp
  3c61e8:	eb1b62c6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c61ec:	e59d0034 	ldr	r0, [sp, #52]
  3c61f0:	eb1b6213 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c61f4:	e51f1c84 	ldr	r1, [pc, #-3204]	; 3c5578 <_ZN6GSMain6updateEP12StateMachine+0x1200>
  3c61f8:	e1a00006 	mov	r0, r6
  3c61fc:	e08f1001 	add	r1, pc, r1
  3c6200:	eb1b672b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c6204:	e1a0b000 	mov	fp, r0
  3c6208:	e2890020 	add	r0, r9, #32	; 0x20
  3c620c:	eb00fcc5 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  3c6210:	e1a01000 	mov	r1, r0
  3c6214:	e59d0038 	ldr	r0, [sp, #56]
  3c6218:	eb1b5ebc 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c621c:	e59d1038 	ldr	r1, [sp, #56]
  3c6220:	e1a0000b 	mov	r0, fp
  3c6224:	eb1b62b7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c6228:	e59d0038 	ldr	r0, [sp, #56]
  3c622c:	eb1b6204 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c6230:	e1a00009 	mov	r0, r9
  3c6234:	e1a01006 	mov	r1, r6
  3c6238:	e3a02001 	mov	r2, #1	; 0x1
  3c623c:	eb21aa8e 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  3c6240:	e1a00006 	mov	r0, r6
  3c6244:	eb1b61fe 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c6248:	e59db020 	ldr	fp, [sp, #32]
  3c624c:	e28d0d16 	add	r0, sp, #1408	; 0x580
  3c6250:	e59d3580 	ldr	r3, [sp, #1408]
  3c6254:	e2800004 	add	r0, r0, #4	; 0x4
  3c6258:	e28b1004 	add	r1, fp, #4	; 0x4
  3c625c:	e2896048 	add	r6, r9, #72	; 0x48
  3c6260:	e2833008 	add	r3, r3, #8	; 0x8
  3c6264:	e58d3004 	str	r3, [sp, #4]
  3c6268:	eb2293aa 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  3c626c:	e59db584 	ldr	fp, [sp, #1412]
  3c6270:	e1a0000b 	mov	r0, fp
  3c6274:	ebfea8ba 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3c6278:	e59d3004 	ldr	r3, [sp, #4]
  3c627c:	e1a0100b 	mov	r1, fp
  3c6280:	e1a02000 	mov	r2, r0
  3c6284:	e1a00003 	mov	r0, r3
  3c6288:	eb22a6be 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3c628c:	e59d0584 	ldr	r0, [sp, #1412]
  3c6290:	e28d1e5b 	add	r1, sp, #1456	; 0x5b0
  3c6294:	e2811008 	add	r1, r1, #8	; 0x8
  3c6298:	e240000c 	sub	r0, r0, #12	; 0xc
  3c629c:	eb229f35 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3c62a0:	e1a00006 	mov	r0, r6
  3c62a4:	eb14c1b8 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  3c62a8:	e5992040 	ldr	r2, [r9, #64]
  3c62ac:	e5993038 	ldr	r3, [r9, #56]
  3c62b0:	e2422004 	sub	r2, r2, #4	; 0x4
  3c62b4:	e1530002 	cmp	r3, r2
  3c62b8:	0a0000dc 	beq	3c6630 <_ZN6GSMain6updateEP12StateMachine+0x22b8>
  3c62bc:	e3530000 	cmp	r3, #0	; 0x0
  3c62c0:	159d2580 	ldrne	r2, [sp, #1408]
  3c62c4:	15832000 	strne	r2, [r3]
  3c62c8:	15993038 	ldrne	r3, [r9, #56]
  3c62cc:	e2833004 	add	r3, r3, #4	; 0x4
  3c62d0:	e5893038 	str	r3, [r9, #56]
  3c62d4:	e1a00006 	mov	r0, r6
  3c62d8:	eb14c1af 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  3c62dc:	e1a0000a 	mov	r0, sl
  3c62e0:	eb1b61d7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c62e4:	e59d0018 	ldr	r0, [sp, #24]
  3c62e8:	eb1b61d5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c62ec:	e59d0030 	ldr	r0, [sp, #48]
  3c62f0:	eb228d5a 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3c62f4:	e59d0010 	ldr	r0, [sp, #16]
  3c62f8:	eb22a25d 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c62fc:	e59d0028 	ldr	r0, [sp, #40]
  3c6300:	eb22a25b 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c6304:	e59dc01c 	ldr	ip, [sp, #28]
  3c6308:	e3a02000 	mov	r2, #0	; 0x0
  3c630c:	e794300c 	ldr	r3, [r4, ip]
  3c6310:	e5c32000 	strb	r2, [r3]
  3c6314:	eafffc5f 	b	3c5498 <_ZN6GSMain6updateEP12StateMachine+0x1120>
  3c6318:	eb07e808 	bl	5c0340 <_ZN14MainMenuLayout17showUpdateMessageEv>
  3c631c:	e3a03001 	mov	r3, #1	; 0x1
  3c6320:	e5c6a000 	strb	sl, [r6]
  3c6324:	e5c83000 	strb	r3, [r8]
  3c6328:	eafff89d 	b	3c45a4 <_ZN6GSMain6updateEP12StateMachine+0x22c>
  3c632c:	e59d3580 	ldr	r3, [sp, #1408]
  3c6330:	e3a02002 	mov	r2, #2	; 0x2
  3c6334:	e5832004 	str	r2, [r3, #4]
  3c6338:	eaffff43 	b	3c604c <_ZN6GSMain6updateEP12StateMachine+0x1cd4>
  3c633c:	e59d357c 	ldr	r3, [sp, #1404]
  3c6340:	e3a02002 	mov	r2, #2	; 0x2
  3c6344:	e5832004 	str	r2, [r3, #4]
  3c6348:	eafffb9b 	b	3c51bc <_ZN6GSMain6updateEP12StateMachine+0xe44>
  3c634c:	e1a0b006 	mov	fp, r6
  3c6350:	eafffee8 	b	3c5ef8 <_ZN6GSMain6updateEP12StateMachine+0x1b80>
  3c6354:	e1a0b006 	mov	fp, r6
  3c6358:	eafffece 	b	3c5e98 <_ZN6GSMain6updateEP12StateMachine+0x1b20>
  3c635c:	e1a0b006 	mov	fp, r6
  3c6360:	eafffeb4 	b	3c5e38 <_ZN6GSMain6updateEP12StateMachine+0x1ac0>
  3c6364:	e1a0b006 	mov	fp, r6
  3c6368:	eafffe9a 	b	3c5dd8 <_ZN6GSMain6updateEP12StateMachine+0x1a60>
  3c636c:	e1a0b006 	mov	fp, r6
  3c6370:	eafff9b5 	b	3c4a4c <_ZN6GSMain6updateEP12StateMachine+0x6d4>
  3c6374:	e1a0b006 	mov	fp, r6
  3c6378:	eafffef6 	b	3c5f58 <_ZN6GSMain6updateEP12StateMachine+0x1be0>
  3c637c:	e1a0b006 	mov	fp, r6
  3c6380:	eafffdb3 	b	3c5a54 <_ZN6GSMain6updateEP12StateMachine+0x16dc>
  3c6384:	e1a0b006 	mov	fp, r6
  3c6388:	eafffd98 	b	3c59f0 <_ZN6GSMain6updateEP12StateMachine+0x1678>
  3c638c:	e1a0b006 	mov	fp, r6
  3c6390:	eafffd7d 	b	3c598c <_ZN6GSMain6updateEP12StateMachine+0x1614>
  3c6394:	e1a0b006 	mov	fp, r6
  3c6398:	eafffd62 	b	3c5928 <_ZN6GSMain6updateEP12StateMachine+0x15b0>
  3c639c:	e1a0b006 	mov	fp, r6
  3c63a0:	eafffe73 	b	3c5d74 <_ZN6GSMain6updateEP12StateMachine+0x19fc>
  3c63a4:	e1a0b006 	mov	fp, r6
  3c63a8:	eafffe58 	b	3c5d10 <_ZN6GSMain6updateEP12StateMachine+0x1998>
  3c63ac:	e1a0b006 	mov	fp, r6
  3c63b0:	eafffe3d 	b	3c5cac <_ZN6GSMain6updateEP12StateMachine+0x1934>
  3c63b4:	e1a0b006 	mov	fp, r6
  3c63b8:	eafffe22 	b	3c5c48 <_ZN6GSMain6updateEP12StateMachine+0x18d0>
  3c63bc:	e1a0b006 	mov	fp, r6
  3c63c0:	eafffe07 	b	3c5be4 <_ZN6GSMain6updateEP12StateMachine+0x186c>
  3c63c4:	e1a0b006 	mov	fp, r6
  3c63c8:	eafffdec 	b	3c5b80 <_ZN6GSMain6updateEP12StateMachine+0x1808>
  3c63cc:	e1a0b006 	mov	fp, r6
  3c63d0:	eafffdd1 	b	3c5b1c <_ZN6GSMain6updateEP12StateMachine+0x17a4>
  3c63d4:	e1a0b006 	mov	fp, r6
  3c63d8:	eafffdb6 	b	3c5ab8 <_ZN6GSMain6updateEP12StateMachine+0x1740>
  3c63dc:	e1a03006 	mov	r3, r6
  3c63e0:	eafffb38 	b	3c50c8 <_ZN6GSMain6updateEP12StateMachine+0xd50>
  3c63e4:	e1a03006 	mov	r3, r6
  3c63e8:	eafffb1c 	b	3c5060 <_ZN6GSMain6updateEP12StateMachine+0xce8>
  3c63ec:	e1a0b006 	mov	fp, r6
  3c63f0:	eafffb00 	b	3c4ff8 <_ZN6GSMain6updateEP12StateMachine+0xc80>
  3c63f4:	e1a0b006 	mov	fp, r6
  3c63f8:	eafffae6 	b	3c4f98 <_ZN6GSMain6updateEP12StateMachine+0xc20>
  3c63fc:	e1a0b006 	mov	fp, r6
  3c6400:	eafffacc 	b	3c4f38 <_ZN6GSMain6updateEP12StateMachine+0xbc0>
  3c6404:	e1a0b006 	mov	fp, r6
  3c6408:	eafffab2 	b	3c4ed8 <_ZN6GSMain6updateEP12StateMachine+0xb60>
  3c640c:	e1a0b006 	mov	fp, r6
  3c6410:	eafffa98 	b	3c4e78 <_ZN6GSMain6updateEP12StateMachine+0xb00>
  3c6414:	e1a0b006 	mov	fp, r6
  3c6418:	eafffa7e 	b	3c4e18 <_ZN6GSMain6updateEP12StateMachine+0xaa0>
  3c641c:	e1a0b006 	mov	fp, r6
  3c6420:	eafffa64 	b	3c4db8 <_ZN6GSMain6updateEP12StateMachine+0xa40>
  3c6424:	e1a0b006 	mov	fp, r6
  3c6428:	eafffa4a 	b	3c4d58 <_ZN6GSMain6updateEP12StateMachine+0x9e0>
  3c642c:	e1a0b006 	mov	fp, r6
  3c6430:	eafffa30 	b	3c4cf8 <_ZN6GSMain6updateEP12StateMachine+0x980>
  3c6434:	e1a0b006 	mov	fp, r6
  3c6438:	eafffa16 	b	3c4c98 <_ZN6GSMain6updateEP12StateMachine+0x920>
  3c643c:	e1a0b006 	mov	fp, r6
  3c6440:	eafff9fc 	b	3c4c38 <_ZN6GSMain6updateEP12StateMachine+0x8c0>
  3c6444:	e1a0b006 	mov	fp, r6
  3c6448:	eafff9e2 	b	3c4bd8 <_ZN6GSMain6updateEP12StateMachine+0x860>
  3c644c:	e1a0b006 	mov	fp, r6
  3c6450:	eafff9c8 	b	3c4b78 <_ZN6GSMain6updateEP12StateMachine+0x800>
  3c6454:	e1a0b006 	mov	fp, r6
  3c6458:	eafff9ae 	b	3c4b18 <_ZN6GSMain6updateEP12StateMachine+0x7a0>
  3c645c:	e59d0030 	ldr	r0, [sp, #48]
  3c6460:	eb228cfe 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3c6464:	eafffc07 	b	3c5488 <_ZN6GSMain6updateEP12StateMachine+0x1110>
  3c6468:	e59d0030 	ldr	r0, [sp, #48]
  3c646c:	eb228cfb 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3c6470:	eaffff9f 	b	3c62f4 <_ZN6GSMain6updateEP12StateMachine+0x1f7c>
  3c6474:	eb21a9e9 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3c6478:	e51f3f04 	ldr	r3, [pc, #-3844]	; 3c557c <_ZN6GSMain6updateEP12StateMachine+0x1204>
  3c647c:	e7943003 	ldr	r3, [r4, r3]
  3c6480:	e5933000 	ldr	r3, [r3]
  3c6484:	e593167c 	ldr	r1, [r3, #1660]
  3c6488:	eb0158d6 	bl	41c7e8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3fd0>
  3c648c:	eafffc4b 	b	3c55c0 <_ZN6GSMain6updateEP12StateMachine+0x1248>
  3c6490:	eb21a9e2 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3c6494:	e3a02000 	mov	r2, #0	; 0x0
  3c6498:	e3a03000 	mov	r3, #0	; 0x0
  3c649c:	e1cd24f8 	strd	r2, [sp, #72]
  3c64a0:	e51f3f2c 	ldr	r3, [pc, #-3884]	; 3c557c <_ZN6GSMain6updateEP12StateMachine+0x1204>
  3c64a4:	e7943003 	ldr	r3, [r4, r3]
  3c64a8:	e5933000 	ldr	r3, [r3]
  3c64ac:	e593167c 	ldr	r1, [r3, #1660]
  3c64b0:	eb0158cc 	bl	41c7e8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3fd0>
  3c64b4:	eafff88e 	b	3c46f4 <_ZN6GSMain6updateEP12StateMachine+0x37c>
  3c64b8:	e51f1f40 	ldr	r1, [pc, #-3904]	; 3c5580 <_ZN6GSMain6updateEP12StateMachine+0x1208>
  3c64bc:	e1a0000a 	mov	r0, sl
  3c64c0:	e28d6e19 	add	r6, sp, #400	; 0x190
  3c64c4:	e28dbe57 	add	fp, sp, #1392	; 0x570
  3c64c8:	e08f1001 	add	r1, pc, r1
  3c64cc:	e2466008 	sub	r6, r6, #8	; 0x8
  3c64d0:	eb1b6677 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c64d4:	e3a01000 	mov	r1, #0	; 0x0
  3c64d8:	e28bb008 	add	fp, fp, #8	; 0x8
  3c64dc:	e1a03000 	mov	r3, r0
  3c64e0:	e1a00006 	mov	r0, r6
  3c64e4:	e58d3004 	str	r3, [sp, #4]
  3c64e8:	eb1b5e08 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c64ec:	e59d3004 	ldr	r3, [sp, #4]
  3c64f0:	e1a01006 	mov	r1, r6
  3c64f4:	e1a00003 	mov	r0, r3
  3c64f8:	eb1b6202 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c64fc:	e1a00006 	mov	r0, r6
  3c6500:	eb1b614f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c6504:	e51f1f88 	ldr	r1, [pc, #-3976]	; 3c5584 <_ZN6GSMain6updateEP12StateMachine+0x120c>
  3c6508:	e59d0018 	ldr	r0, [sp, #24]
  3c650c:	e08f1001 	add	r1, pc, r1
  3c6510:	eb1b6667 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c6514:	e1a0100a 	mov	r1, sl
  3c6518:	eb1b61fa 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c651c:	e51f1f9c 	ldr	r1, [pc, #-3996]	; 3c5588 <_ZN6GSMain6updateEP12StateMachine+0x1210>
  3c6520:	e28d2e5b 	add	r2, sp, #1456	; 0x5b0
  3c6524:	e1a0000b 	mov	r0, fp
  3c6528:	e2822004 	add	r2, r2, #4	; 0x4
  3c652c:	e08f1001 	add	r1, pc, r1
  3c6530:	eb22a0f9 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3c6534:	e59dc020 	ldr	ip, [sp, #32]
  3c6538:	e1a0100b 	mov	r1, fp
  3c653c:	e28c0004 	add	r0, ip, #4	; 0x4
  3c6540:	eb2282f5 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  3c6544:	e1a0000b 	mov	r0, fp
  3c6548:	eb22a1c9 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c654c:	e59d2020 	ldr	r2, [sp, #32]
  3c6550:	e3a01000 	mov	r1, #0	; 0x0
  3c6554:	e282002c 	add	r0, r2, #44	; 0x2c
  3c6558:	eb22088d 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3c655c:	e59d0020 	ldr	r0, [sp, #32]
  3c6560:	e59d1018 	ldr	r1, [sp, #24]
  3c6564:	eb1b813e 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3c6568:	eafffb1a 	b	3c51d8 <_ZN6GSMain6updateEP12StateMachine+0xe60>
  3c656c:	e51f1fe8 	ldr	r1, [pc, #-4072]	; 3c558c <_ZN6GSMain6updateEP12StateMachine+0x1214>
  3c6570:	e1a0000a 	mov	r0, sl
  3c6574:	e28d6fea 	add	r6, sp, #936	; 0x3a8
  3c6578:	e28dbd16 	add	fp, sp, #1408	; 0x580
  3c657c:	e08f1001 	add	r1, pc, r1
  3c6580:	e28bb008 	add	fp, fp, #8	; 0x8
  3c6584:	eb1b664a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c6588:	e3a01000 	mov	r1, #0	; 0x0
  3c658c:	e1a03000 	mov	r3, r0
  3c6590:	e1a00006 	mov	r0, r6
  3c6594:	e58d3004 	str	r3, [sp, #4]
  3c6598:	eb1b5ddc 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3c659c:	e59d3004 	ldr	r3, [sp, #4]
  3c65a0:	e1a01006 	mov	r1, r6
  3c65a4:	e1a00003 	mov	r0, r3
  3c65a8:	eb1b61d6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c65ac:	e1a00006 	mov	r0, r6
  3c65b0:	eb1b6123 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3c65b4:	e59f1084 	ldr	r1, [pc, #132]	; 3c6640 <_ZN6GSMain6updateEP12StateMachine+0x22c8>
  3c65b8:	e59d0018 	ldr	r0, [sp, #24]
  3c65bc:	e08f1001 	add	r1, pc, r1
  3c65c0:	eb1b663b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3c65c4:	e1a0100a 	mov	r1, sl
  3c65c8:	eb1b61ce 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3c65cc:	e59f1070 	ldr	r1, [pc, #112]	; 3c6644 <_ZN6GSMain6updateEP12StateMachine+0x22cc>
  3c65d0:	e28d2e5b 	add	r2, sp, #1456	; 0x5b0
  3c65d4:	e1a0000b 	mov	r0, fp
  3c65d8:	e282200c 	add	r2, r2, #12	; 0xc
  3c65dc:	e08f1001 	add	r1, pc, r1
  3c65e0:	eb22a0cd 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3c65e4:	e59d3020 	ldr	r3, [sp, #32]
  3c65e8:	e1a0100b 	mov	r1, fp
  3c65ec:	e2830004 	add	r0, r3, #4	; 0x4
  3c65f0:	eb2282c9 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  3c65f4:	e1a0000b 	mov	r0, fp
  3c65f8:	eb22a19d 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  3c65fc:	e59db020 	ldr	fp, [sp, #32]
  3c6600:	e3a01000 	mov	r1, #0	; 0x0
  3c6604:	e28b002c 	add	r0, fp, #44	; 0x2c
  3c6608:	eb220861 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  3c660c:	e59d0020 	ldr	r0, [sp, #32]
  3c6610:	e59d1018 	ldr	r1, [sp, #24]
  3c6614:	eb1b8112 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3c6618:	eafffe92 	b	3c6068 <_ZN6GSMain6updateEP12StateMachine+0x1cf0>
  3c661c:	e28d1e57 	add	r1, sp, #1392	; 0x570
  3c6620:	e2890020 	add	r0, r9, #32	; 0x20
  3c6624:	e281100c 	add	r1, r1, #12	; 0xc
  3c6628:	eb012637 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  3c662c:	eafffb8d 	b	3c5468 <_ZN6GSMain6updateEP12StateMachine+0x10f0>
  3c6630:	e2890020 	add	r0, r9, #32	; 0x20
  3c6634:	e28d1d16 	add	r1, sp, #1408	; 0x580
  3c6638:	eb012633 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  3c663c:	eaffff24 	b	3c62d4 <_ZN6GSMain6updateEP12StateMachine+0x1f5c>
  3c6640:	009d79fc 	.word	0x009d79fc
  3c6644:	009adf08 	.word	0x009adf08
