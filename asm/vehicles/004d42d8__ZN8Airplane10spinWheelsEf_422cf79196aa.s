/* _ZN8Airplane10spinWheelsEf
 * Airplane::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24418
 * Address: 0x004d42d8  Size: 0x954
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 24418
 * Status: analysis listing
 */

004d42d8 <_ZN8Airplane10spinWheelsEf>:
  4d42d8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4d42dc:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4d42e0:	e59f53bc 	ldr	r5, [pc, #956]	; 4d46a4 <_ZN8Airplane10spinWheelsEf+0x3cc>
  4d42e4:	ee081a90 	fmsr	s17, r1
  4d42e8:	e59f33b8 	ldr	r3, [pc, #952]	; 4d46a8 <_ZN8Airplane10spinWheelsEf+0x3d0>
  4d42ec:	e24dd080 	sub	sp, sp, #128	; 0x80
  4d42f0:	e08f5005 	add	r5, pc, r5
  4d42f4:	e1a04000 	mov	r4, r0
  4d42f8:	e7956003 	ldr	r6, [r5, r3]
  4d42fc:	e5968000 	ldr	r8, [r6]
  4d4300:	e3580000 	cmp	r8, #0	; 0x0
  4d4304:	0a000224 	beq	4d4b9c <_ZN8Airplane10spinWheelsEf+0x8c4>
  4d4308:	e5943838 	ldr	r3, [r4, #2104]
  4d430c:	e3530001 	cmp	r3, #1	; 0x1
  4d4310:	0a000182 	beq	4d4920 <_ZN8Airplane10spinWheelsEf+0x648>
  4d4314:	e3530003 	cmp	r3, #3	; 0x3
  4d4318:	0a000170 	beq	4d48e0 <_ZN8Airplane10spinWheelsEf+0x608>
  4d431c:	e5d466c2 	ldrb	r6, [r4, #1730]
  4d4320:	e2842e83 	add	r2, r4, #2096	; 0x830
  4d4324:	e282200c 	add	r2, r2, #12	; 0xc
  4d4328:	edd27a00 	flds	s15, [r2]
  4d432c:	e3560000 	cmp	r6, #0	; 0x0
  4d4330:	1a000023 	bne	4d43c4 <_ZN8Airplane10spinWheelsEf+0xec>
  4d4334:	ed9f7ae6 	flds	s14, [pc, #920]
  4d4338:	ee878a87 	fdivs	s16, s15, s14
  4d433c:	e59f1368 	ldr	r1, [pc, #872]	; 4d46ac <_ZN8Airplane10spinWheelsEf+0x3d4>
  4d4340:	e28d7074 	add	r7, sp, #116	; 0x74
  4d4344:	e28d207c 	add	r2, sp, #124	; 0x7c
  4d4348:	e1a00007 	mov	r0, r7
  4d434c:	e08f1001 	add	r1, pc, r1
  4d4350:	e5948024 	ldr	r8, [r4, #36]
  4d4354:	ebfc833b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4d4358:	e1a01007 	mov	r1, r7
  4d435c:	e1a00008 	mov	r0, r8
  4d4360:	eef77a00 	fconsts	s15, #112
  4d4364:	ee777ac8 	fsubs	s15, s15, s16
  4d4368:	ee172a90 	fmrs	r2, s15
  4d436c:	ebfb54d2 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4d4370:	e59f3338 	ldr	r3, [pc, #824]	; 4d46b0 <_ZN8Airplane10spinWheelsEf+0x3d8>
  4d4374:	e59d8074 	ldr	r8, [sp, #116]
  4d4378:	e7957003 	ldr	r7, [r5, r3]
  4d437c:	e248800c 	sub	r8, r8, #12	; 0xc
  4d4380:	e1580007 	cmp	r8, r7
  4d4384:	1a00021a 	bne	4d4bf4 <_ZN8Airplane10spinWheelsEf+0x91c>
  4d4388:	e59f1324 	ldr	r1, [pc, #804]	; 4d46b4 <_ZN8Airplane10spinWheelsEf+0x3dc>
  4d438c:	e28d6070 	add	r6, sp, #112	; 0x70
  4d4390:	e5948024 	ldr	r8, [r4, #36]
  4d4394:	e1a00006 	mov	r0, r6
  4d4398:	e08f1001 	add	r1, pc, r1
  4d439c:	e28d2078 	add	r2, sp, #120	; 0x78
  4d43a0:	ebfc8328 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4d43a4:	e1a01006 	mov	r1, r6
  4d43a8:	e1a00008 	mov	r0, r8
  4d43ac:	ee182a10 	fmrs	r2, s16
  4d43b0:	ebfb54c1 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4d43b4:	e59d6070 	ldr	r6, [sp, #112]
  4d43b8:	e246600c 	sub	r6, r6, #12	; 0xc
  4d43bc:	e1560007 	cmp	r6, r7
  4d43c0:	1a000202 	bne	4d4bd0 <_ZN8Airplane10spinWheelsEf+0x8f8>
  4d43c4:	e5942050 	ldr	r2, [r4, #80]
  4d43c8:	e300311e 	movw	r3, #286	; 0x11e
  4d43cc:	ed9f8abd 	flds	s16, [pc, #756]
  4d43d0:	ed8d8a08 	fsts	s16, [sp, #32]
  4d43d4:	e1520003 	cmp	r2, r3
  4d43d8:	ed8d8a09 	fsts	s16, [sp, #36]
  4d43dc:	ed8d8a0a 	fsts	s16, [sp, #40]
  4d43e0:	0a000022 	beq	4d4470 <_ZN8Airplane10spinWheelsEf+0x198>
  4d43e4:	e594395c 	ldr	r3, [r4, #2396]
  4d43e8:	e28d8060 	add	r8, sp, #96	; 0x60
  4d43ec:	e1a00003 	mov	r0, r3
  4d43f0:	e5933000 	ldr	r3, [r3]
  4d43f4:	e1a0e00f 	mov	lr, pc
  4d43f8:	e593f09c 	ldr	pc, [r3, #156]
  4d43fc:	e28d1020 	add	r1, sp, #32	; 0x20
  4d4400:	ebff3c34 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4d4404:	eddf7ab0 	flds	s15, [pc, #704]
  4d4408:	ed9d7a08 	flds	s14, [sp, #32]
  4d440c:	eddd6a0a 	flds	s13, [sp, #40]
  4d4410:	ee277a27 	fmuls	s14, s14, s15
  4d4414:	eddd5a09 	flds	s11, [sp, #36]
  4d4418:	e2842e83 	add	r2, r4, #2096	; 0x830
  4d441c:	e594695c 	ldr	r6, [r4, #2396]
  4d4420:	e282200c 	add	r2, r2, #12	; 0xc
  4d4424:	ed926a00 	flds	s12, [r2]
  4d4428:	e1a00008 	mov	r0, r8
  4d442c:	ee666aa7 	fmuls	s13, s13, s15
  4d4430:	ed8d7a08 	fsts	s14, [sp, #32]
  4d4434:	ee657aa7 	fmuls	s15, s11, s15
  4d4438:	edcd6a0a 	fsts	s13, [sp, #40]
  4d443c:	edcd7a09 	fsts	s15, [sp, #36]
  4d4440:	ee487a86 	fmacs	s15, s17, s12
  4d4444:	e5963000 	ldr	r3, [r6]
  4d4448:	e59370a0 	ldr	r7, [r3, #160]
  4d444c:	ee766a88 	fadds	s13, s13, s16
  4d4450:	ee172a90 	fmrs	r2, s15
  4d4454:	ee378a08 	fadds	s16, s14, s16
  4d4458:	ee163a90 	fmrs	r3, s13
  4d445c:	ee181a10 	fmrs	r1, s16
  4d4460:	ebff3a1a 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4d4464:	e1a00006 	mov	r0, r6
  4d4468:	e1a01008 	mov	r1, r8
  4d446c:	e12fff37 	blx	r7
  4d4470:	edd47a52 	flds	s15, [r4, #328]
  4d4474:	edd44a4f 	flds	s9, [r4, #316]
  4d4478:	ee677aa7 	fmuls	s15, s15, s15
  4d447c:	ed945a51 	flds	s10, [r4, #324]
  4d4480:	edd45a4e 	flds	s11, [r4, #312]
  4d4484:	edd46a50 	flds	s13, [r4, #320]
  4d4488:	ed946a53 	flds	s12, [r4, #332]
  4d448c:	ed944a6b 	flds	s8, [r4, #428]
  4d4490:	edd43a6c 	flds	s7, [r4, #432]
  4d4494:	e5943488 	ldr	r3, [r4, #1160]
  4d4498:	ee033a10 	fmsr	s6, r3
  4d449c:	e59462e0 	ldr	r6, [r4, #736]
  4d44a0:	ee247aa4 	fmuls	s14, s9, s9
  4d44a4:	ee457a05 	fmacs	s15, s10, s10
  4d44a8:	ee057aa5 	fmacs	s14, s11, s11
  4d44ac:	ee467a06 	fmacs	s15, s12, s12
  4d44b0:	ee067aa6 	fmacs	s14, s13, s13
  4d44b4:	ee377ac7 	fsubs	s14, s15, s14
  4d44b8:	ee747a27 	fadds	s15, s8, s15
  4d44bc:	ee337a87 	fadds	s14, s7, s14
  4d44c0:	edc47a6b 	fsts	s15, [r4, #428]
  4d44c4:	eddf7a74 	flds	s15, [pc, #464]
  4d44c8:	eef86a43 	fuitos	s13, s6
  4d44cc:	ed847a6c 	fsts	s14, [r4, #432]
  4d44d0:	ed9f7a72 	flds	s14, [pc, #456]
  4d44d4:	e5d630d4 	ldrb	r3, [r6, #212]
  4d44d8:	e3530000 	cmp	r3, #0	; 0x0
  4d44dc:	ee287a87 	fmuls	s14, s17, s14
  4d44e0:	ee667aa7 	fmuls	s15, s13, s15
  4d44e4:	eec78a27 	fdivs	s17, s14, s15
  4d44e8:	1a00007b 	bne	4d46dc <_ZN8Airplane10spinWheelsEf+0x404>
  4d44ec:	e5d63124 	ldrb	r3, [r6, #292]
  4d44f0:	e3530000 	cmp	r3, #0	; 0x0
  4d44f4:	1a000078 	bne	4d46dc <_ZN8Airplane10spinWheelsEf+0x404>
  4d44f8:	e5d63034 	ldrb	r3, [r6, #52]
  4d44fc:	e3530000 	cmp	r3, #0	; 0x0
  4d4500:	12863050 	addne	r3, r6, #80	; 0x50
  4d4504:	1a000003 	bne	4d4518 <_ZN8Airplane10spinWheelsEf+0x240>
  4d4508:	e2863050 	add	r3, r6, #80	; 0x50
  4d450c:	e5d32034 	ldrb	r2, [r3, #52]
  4d4510:	e3520000 	cmp	r2, #0	; 0x0
  4d4514:	0a00005d 	beq	4d4690 <_ZN8Airplane10spinWheelsEf+0x3b8>
  4d4518:	edd37a03 	flds	s15, [r3, #12]
  4d451c:	ed963a03 	flds	s6, [r6, #12]
  4d4520:	ee333a27 	fadds	s6, s6, s15
  4d4524:	ed962a04 	flds	s4, [r6, #16]
  4d4528:	edd32a04 	flds	s5, [r3, #16]
  4d452c:	ed9f5a67 	flds	s10, [pc, #412]
  4d4530:	e5943184 	ldr	r3, [r4, #388]
  4d4534:	edd33a11 	flds	s7, [r3, #68]
  4d4538:	edd35a17 	flds	s11, [r3, #92]
  4d453c:	ed936a16 	flds	s12, [r3, #88]
  4d4540:	ed934a12 	flds	s8, [r3, #72]
  4d4544:	edd36a15 	flds	s13, [r3, #84]
  4d4548:	e59432c4 	ldr	r3, [r4, #708]
  4d454c:	e2842d1b 	add	r2, r4, #1728	; 0x6c0
  4d4550:	e2822004 	add	r2, r2, #4	; 0x4
  4d4554:	ed927a00 	flds	s14, [r2]
  4d4558:	e3530003 	cmp	r3, #3	; 0x3
  4d455c:	edd44a66 	flds	s9, [r4, #408]
  4d4560:	eddf9a58 	flds	s19, [pc, #352]
  4d4564:	eef67a00 	fconsts	s15, #96
  4d4568:	ee233a27 	fmuls	s6, s6, s15
  4d456c:	ee722a22 	fadds	s5, s4, s5
  4d4570:	ee833a05 	fdivs	s6, s6, s10
  4d4574:	ee622aa7 	fmuls	s5, s5, s15
  4d4578:	ee825a85 	fdivs	s10, s5, s10
  4d457c:	ee733a63 	fsubs	s7, s6, s7
  4d4580:	ee056aa3 	fmacs	s12, s11, s7
  4d4584:	ee355a44 	fsubs	s10, s10, s8
  4d4588:	ee456ac5 	fnmacs	s13, s11, s10
  4d458c:	ee266a06 	fmuls	s12, s12, s12
  4d4590:	ee066aa6 	fmacs	s12, s13, s13
  4d4594:	eeb16ac6 	fsqrts	s12, s12
  4d4598:	eeff5a00 	fconsts	s11, #240
  4d459c:	eef76a00 	fconsts	s13, #112
  4d45a0:	1ef06a65 	fcpysne	s13, s11
  4d45a4:	ee666a86 	fmuls	s13, s13, s12
  4d45a8:	ee067aa8 	fmacs	s14, s13, s17
  4d45ac:	ee648aa7 	fmuls	s17, s9, s15
  4d45b0:	ee173a10 	fmrs	r3, s14
  4d45b4:	e58436c4 	str	r3, [r4, #1732]
  4d45b8:	ee180a90 	fmrs	r0, s17
  4d45bc:	ee279a67 	fnmuls	s18, s14, s15
  4d45c0:	ebfa7320 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4d45c4:	ee080a10 	fmsr	s16, r0
  4d45c8:	ee180a90 	fmrs	r0, s17
  4d45cc:	ebfa7230 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4d45d0:	ee687a29 	fmuls	s15, s16, s19
  4d45d4:	ed8d8a0e 	fsts	s16, [sp, #56]
  4d45d8:	edcd7a0d 	fsts	s15, [sp, #52]
  4d45dc:	edcd7a0c 	fsts	s15, [sp, #48]
  4d45e0:	e58d003c 	str	r0, [sp, #60]
  4d45e4:	ee190a10 	fmrs	r0, s18
  4d45e8:	ebfa7316 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4d45ec:	ee080a90 	fmsr	s17, r0
  4d45f0:	ee190a10 	fmrs	r0, s18
  4d45f4:	ebfa7226 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4d45f8:	edd47a52 	flds	s15, [r4, #328]
  4d45fc:	ee677aa7 	fmuls	s15, s15, s15
  4d4600:	edd46a51 	flds	s13, [r4, #324]
  4d4604:	ed947a53 	flds	s14, [r4, #332]
  4d4608:	edcd8a08 	fsts	s17, [sp, #32]
  4d460c:	ee467aa6 	fmacs	s15, s13, s13
  4d4610:	e58d002c 	str	r0, [sp, #44]
  4d4614:	ee477a07 	fmacs	s15, s14, s14
  4d4618:	ee288aa9 	fmuls	s16, s17, s19
  4d461c:	eef47ae9 	fcmpes	s15, s19
  4d4620:	ed8d8a0a 	fsts	s16, [sp, #40]
  4d4624:	ed8d8a09 	fsts	s16, [sp, #36]
  4d4628:	eef1fa10 	fmstat
  4d462c:	ca0000dd 	bgt	4d49a8 <_ZN8Airplane10spinWheelsEf+0x6d0>
  4d4630:	e59437d0 	ldr	r3, [r4, #2000]
  4d4634:	e3530000 	cmp	r3, #0	; 0x0
  4d4638:	d3a02000 	movle	r2, #0	; 0x0
  4d463c:	c59437dc 	ldrgt	r3, [r4, #2012]
  4d4640:	c5932000 	ldrgt	r2, [r3]
  4d4644:	e59f306c 	ldr	r3, [pc, #108]	; 4d46b8 <_ZN8Airplane10spinWheelsEf+0x3e0>
  4d4648:	e7953003 	ldr	r3, [r5, r3]
  4d464c:	e5933000 	ldr	r3, [r3]
  4d4650:	e1530002 	cmp	r3, r2
  4d4654:	0a0000d3 	beq	4d49a8 <_ZN8Airplane10spinWheelsEf+0x6d0>
  4d4658:	e5963000 	ldr	r3, [r6]
  4d465c:	e28d5020 	add	r5, sp, #32	; 0x20
  4d4660:	e1a01005 	mov	r1, r5
  4d4664:	e1a00003 	mov	r0, r3
  4d4668:	e5933000 	ldr	r3, [r3]
  4d466c:	e1a0e00f 	mov	lr, pc
  4d4670:	e593f0a0 	ldr	pc, [r3, #160]
  4d4674:	e59432e0 	ldr	r3, [r4, #736]
  4d4678:	e1a01005 	mov	r1, r5
  4d467c:	e5933050 	ldr	r3, [r3, #80]
  4d4680:	e1a00003 	mov	r0, r3
  4d4684:	e5933000 	ldr	r3, [r3]
  4d4688:	e1a0e00f 	mov	lr, pc
  4d468c:	e593f0a0 	ldr	pc, [r3, #160]
  4d4690:	e28dd080 	add	sp, sp, #128	; 0x80
  4d4694:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4d4698:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4d469c:	3c23d70a 	.word	0x3c23d70a
  4d46a0:	3a83126f 	.word	0x3a83126f
  4d46a4:	009b11b4 	.word	0x009b11b4
  4d46a8:	00001ad4 	.word	0x00001ad4
  4d46ac:	0086f1f4 	.word	0x0086f1f4
  4d46b0:	000041b8 	.word	0x000041b8
  4d46b4:	0086f084 	.word	0x0086f084
  4d46b8:	00003748 	.word	0x00003748
  4d46bc:	0086eb10 	.word	0x0086eb10
  4d46c0:	0086eaf4 	.word	0x0086eaf4
  4d46c4:	000019f8 	.word	0x000019f8
  4d46c8:	00000000 	.word	0x00000000
  4d46cc:	3c8efa35 	.word	0x3c8efa35
  4d46d0:	42c80000 	.word	0x42c80000
  4d46d4:	3cf5c28f 	.word	0x3cf5c28f
  4d46d8:	447a0000 	.word	0x447a0000
  4d46dc:	ed1f8a07 	flds	s16, [pc, #-28]
  4d46e0:	ed8d8a08 	fsts	s16, [sp, #32]
  4d46e4:	ed8d8a09 	fsts	s16, [sp, #36]
  4d46e8:	ed8d8a0a 	fsts	s16, [sp, #40]
  4d46ec:	ed8d8a0c 	fsts	s16, [sp, #48]
  4d46f0:	ed8d8a0d 	fsts	s16, [sp, #52]
  4d46f4:	ed8d8a0e 	fsts	s16, [sp, #56]
  4d46f8:	e59630a0 	ldr	r3, [r6, #160]
  4d46fc:	ed1f9a0e 	flds	s18, [pc, #-56]
  4d4700:	ed5f9a0e 	flds	s19, [pc, #-56]
  4d4704:	e1a00003 	mov	r0, r3
  4d4708:	eeb7aa00 	fconsts	s20, #112
  4d470c:	e5933000 	ldr	r3, [r3]
  4d4710:	e28d8050 	add	r8, sp, #80	; 0x50
  4d4714:	e1a0e00f 	mov	lr, pc
  4d4718:	e593f09c 	ldr	pc, [r3, #156]
  4d471c:	e28d1020 	add	r1, sp, #32	; 0x20
  4d4720:	ebff3b6c 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4d4724:	eddd7a08 	flds	s15, [sp, #32]
  4d4728:	e59432e0 	ldr	r3, [r4, #736]
  4d472c:	ed9d7a09 	flds	s14, [sp, #36]
  4d4730:	e28da040 	add	sl, sp, #64	; 0x40
  4d4734:	ee677a89 	fmuls	s15, s15, s18
  4d4738:	ee277a09 	fmuls	s14, s14, s18
  4d473c:	edcd7a08 	fsts	s15, [sp, #32]
  4d4740:	eddd7a0a 	flds	s15, [sp, #40]
  4d4744:	ee677a89 	fmuls	s15, s15, s18
  4d4748:	ed8d7a09 	fsts	s14, [sp, #36]
  4d474c:	edcd7a0a 	fsts	s15, [sp, #40]
  4d4750:	e59330f0 	ldr	r3, [r3, #240]
  4d4754:	eeffaa00 	fconsts	s21, #240
  4d4758:	e1a00003 	mov	r0, r3
  4d475c:	e5933000 	ldr	r3, [r3]
  4d4760:	e1a0e00f 	mov	lr, pc
  4d4764:	e593f09c 	ldr	pc, [r3, #156]
  4d4768:	e28d1030 	add	r1, sp, #48	; 0x30
  4d476c:	ebff3b59 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4d4770:	eddd7a0c 	flds	s15, [sp, #48]
  4d4774:	e5943184 	ldr	r3, [r4, #388]
  4d4778:	ed9d7a0e 	flds	s14, [sp, #56]
  4d477c:	e594c2c4 	ldr	ip, [r4, #708]
  4d4780:	e1a00008 	mov	r0, r8
  4d4784:	e59422e0 	ldr	r2, [r4, #736]
  4d4788:	e35c0003 	cmp	ip, #3	; 0x3
  4d478c:	e28210a0 	add	r1, r2, #160	; 0xa0
  4d4790:	ee677a89 	fmuls	s15, s15, s18
  4d4794:	ee277a09 	fmuls	s14, s14, s18
  4d4798:	edcd7a0c 	fsts	s15, [sp, #48]
  4d479c:	eddd7a0d 	flds	s15, [sp, #52]
  4d47a0:	ee677a89 	fmuls	s15, s15, s18
  4d47a4:	ed8d7a0e 	fsts	s14, [sp, #56]
  4d47a8:	edcd7a0d 	fsts	s15, [sp, #52]
  4d47ac:	edd17a03 	flds	s15, [r1, #12]
  4d47b0:	eec74aa9 	fdivs	s9, s15, s19
  4d47b4:	edd15a04 	flds	s11, [r1, #16]
  4d47b8:	ed935a11 	flds	s10, [r3, #68]
  4d47bc:	edd36a17 	flds	s13, [r3, #92]
  4d47c0:	ed937a16 	flds	s14, [r3, #88]
  4d47c4:	ed936a12 	flds	s12, [r3, #72]
  4d47c8:	edd37a15 	flds	s15, [r3, #84]
  4d47cc:	e59260a0 	ldr	r6, [r2, #160]
  4d47d0:	e5963000 	ldr	r3, [r6]
  4d47d4:	e59370a0 	ldr	r7, [r3, #160]
  4d47d8:	eec55aa9 	fdivs	s11, s11, s19
  4d47dc:	ee345ac5 	fsubs	s10, s9, s10
  4d47e0:	ee067a85 	fmacs	s14, s13, s10
  4d47e4:	ee356ac6 	fsubs	s12, s11, s12
  4d47e8:	ee467ac6 	fnmacs	s15, s13, s12
  4d47ec:	ee277a07 	fmuls	s14, s14, s14
  4d47f0:	ee077aa7 	fmacs	s14, s15, s15
  4d47f4:	eeb17ac7 	fsqrts	s14, s14
  4d47f8:	0ef07a6a 	fcpyseq	s15, s21
  4d47fc:	1ef07a4a 	fcpysne	s15, s20
  4d4800:	ee277a87 	fmuls	s14, s15, s14
  4d4804:	eddd7a08 	flds	s15, [sp, #32]
  4d4808:	ee477a28 	fmacs	s15, s14, s17
  4d480c:	ee171a90 	fmrs	r1, s15
  4d4810:	eddd7a09 	flds	s15, [sp, #36]
  4d4814:	ee777a88 	fadds	s15, s15, s16
  4d4818:	ee172a90 	fmrs	r2, s15
  4d481c:	eddd7a0a 	flds	s15, [sp, #40]
  4d4820:	ee777a88 	fadds	s15, s15, s16
  4d4824:	ee173a90 	fmrs	r3, s15
  4d4828:	ebff3928 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4d482c:	e1a00006 	mov	r0, r6
  4d4830:	e1a01008 	mov	r1, r8
  4d4834:	e12fff37 	blx	r7
  4d4838:	e59422e0 	ldr	r2, [r4, #736]
  4d483c:	e5943184 	ldr	r3, [r4, #388]
  4d4840:	ed935a11 	flds	s10, [r3, #68]
  4d4844:	e28210f0 	add	r1, r2, #240	; 0xf0
  4d4848:	edd14a03 	flds	s9, [r1, #12]
  4d484c:	eec44aa9 	fdivs	s9, s9, s19
  4d4850:	edd15a04 	flds	s11, [r1, #16]
  4d4854:	edd36a17 	flds	s13, [r3, #92]
  4d4858:	ed937a16 	flds	s14, [r3, #88]
  4d485c:	ed936a12 	flds	s12, [r3, #72]
  4d4860:	edd37a15 	flds	s15, [r3, #84]
  4d4864:	e59432c4 	ldr	r3, [r4, #708]
  4d4868:	e1a0000a 	mov	r0, sl
  4d486c:	e59260f0 	ldr	r6, [r2, #240]
  4d4870:	e3530003 	cmp	r3, #3	; 0x3
  4d4874:	e5963000 	ldr	r3, [r6]
  4d4878:	e59370a0 	ldr	r7, [r3, #160]
  4d487c:	eec55aa9 	fdivs	s11, s11, s19
  4d4880:	ee345ac5 	fsubs	s10, s9, s10
  4d4884:	ee067a85 	fmacs	s14, s13, s10
  4d4888:	ee356ac6 	fsubs	s12, s11, s12
  4d488c:	ee467ac6 	fnmacs	s15, s13, s12
  4d4890:	ee277a07 	fmuls	s14, s14, s14
  4d4894:	ee077aa7 	fmacs	s14, s15, s15
  4d4898:	eddd7a0e 	flds	s15, [sp, #56]
  4d489c:	eeb17ac7 	fsqrts	s14, s14
  4d48a0:	0eb0aa6a 	fcpyseq	s20, s21
  4d48a4:	ee2a7a07 	fmuls	s14, s20, s14
  4d48a8:	ee777a88 	fadds	s15, s15, s16
  4d48ac:	ee173a90 	fmrs	r3, s15
  4d48b0:	eddd7a0c 	flds	s15, [sp, #48]
  4d48b4:	ee477a28 	fmacs	s15, s14, s17
  4d48b8:	ee171a90 	fmrs	r1, s15
  4d48bc:	eddd7a0d 	flds	s15, [sp, #52]
  4d48c0:	ee378a88 	fadds	s16, s15, s16
  4d48c4:	ee182a10 	fmrs	r2, s16
  4d48c8:	ebff3900 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4d48cc:	e1a00006 	mov	r0, r6
  4d48d0:	e1a0100a 	mov	r1, sl
  4d48d4:	e12fff37 	blx	r7
  4d48d8:	e59462e0 	ldr	r6, [r4, #736]
  4d48dc:	eaffff05 	b	4d44f8 <_ZN8Airplane10spinWheelsEf+0x220>
  4d48e0:	ed5f7a84 	flds	s15, [pc, #-528]
  4d48e4:	eec86aa7 	fdivs	s13, s17, s15
  4d48e8:	ed1f7a87 	flds	s14, [pc, #-540]
  4d48ec:	e2843e83 	add	r3, r4, #2096	; 0x830
  4d48f0:	e283300c 	add	r3, r3, #12	; 0xc
  4d48f4:	edd37a00 	flds	s15, [r3]
  4d48f8:	ee666a87 	fmuls	s13, s13, s14
  4d48fc:	eebe7a00 	fconsts	s14, #224
  4d4900:	ee467a87 	fmacs	s15, s13, s14
  4d4904:	eef57ac0 	fcmpezs	s15
  4d4908:	ee172a90 	fmrs	r2, s15
  4d490c:	e584283c 	str	r2, [r4, #2108]
  4d4910:	eef1fa10 	fmstat
  4d4914:	9a000066 	bls	4d4ab4 <_ZN8Airplane10spinWheelsEf+0x7dc>
  4d4918:	e5d466c2 	ldrb	r6, [r4, #1730]
  4d491c:	eafffe82 	b	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d4920:	e2843e83 	add	r3, r4, #2096	; 0x830
  4d4924:	e283300c 	add	r3, r3, #12	; 0xc
  4d4928:	edd37a00 	flds	s15, [r3]
  4d492c:	eef57ac0 	fcmpezs	s15
  4d4930:	eef1fa10 	fmstat
  4d4934:	9a000035 	bls	4d4a10 <_ZN8Airplane10spinWheelsEf+0x738>
  4d4938:	e5d466c2 	ldrb	r6, [r4, #1730]
  4d493c:	ed1f7a9c 	flds	s14, [pc, #-624]
  4d4940:	ee286a87 	fmuls	s12, s17, s14
  4d4944:	ed5f6a9d 	flds	s13, [pc, #-628]
  4d4948:	ee866a26 	fdivs	s12, s12, s13
  4d494c:	eef66a00 	fconsts	s13, #96
  4d4950:	ee467a26 	fmacs	s15, s12, s13
  4d4954:	eef47ac7 	fcmpes	s15, s14
  4d4958:	ee173a90 	fmrs	r3, s15
  4d495c:	e584383c 	str	r3, [r4, #2108]
  4d4960:	eef1fa10 	fmstat
  4d4964:	bafffe70 	blt	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d4968:	e59437d0 	ldr	r3, [r4, #2000]
  4d496c:	e3530000 	cmp	r3, #0	; 0x0
  4d4970:	dafffe6d 	ble	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d4974:	e59437dc 	ldr	r3, [r4, #2012]
  4d4978:	e5933000 	ldr	r3, [r3]
  4d497c:	e3530000 	cmp	r3, #0	; 0x0
  4d4980:	0afffe69 	beq	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d4984:	e5d436d0 	ldrb	r3, [r4, #1744]
  4d4988:	e3530000 	cmp	r3, #0	; 0x0
  4d498c:	1afffe66 	bne	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d4990:	ee172a10 	fmrs	r2, s14
  4d4994:	e3a03002 	mov	r3, #2	; 0x2
  4d4998:	e584283c 	str	r2, [r4, #2108]
  4d499c:	eef07a47 	fcpys	s15, s14
  4d49a0:	e5843838 	str	r3, [r4, #2104]
  4d49a4:	eafffe60 	b	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d49a8:	e5968000 	ldr	r8, [r6]
  4d49ac:	e28d5020 	add	r5, sp, #32	; 0x20
  4d49b0:	e28d7010 	add	r7, sp, #16	; 0x10
  4d49b4:	e28d6030 	add	r6, sp, #48	; 0x30
  4d49b8:	e1a02005 	mov	r2, r5
  4d49bc:	e1a00007 	mov	r0, r7
  4d49c0:	e5983000 	ldr	r3, [r8]
  4d49c4:	e1a01006 	mov	r1, r6
  4d49c8:	e1a0900d 	mov	r9, sp
  4d49cc:	e593a0a0 	ldr	sl, [r3, #160]
  4d49d0:	ebff39cf 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4d49d4:	e1a00008 	mov	r0, r8
  4d49d8:	e1a01007 	mov	r1, r7
  4d49dc:	e12fff3a 	blx	sl
  4d49e0:	e59432e0 	ldr	r3, [r4, #736]
  4d49e4:	e1a01006 	mov	r1, r6
  4d49e8:	e1a02005 	mov	r2, r5
  4d49ec:	e1a0000d 	mov	r0, sp
  4d49f0:	e5934050 	ldr	r4, [r3, #80]
  4d49f4:	e5943000 	ldr	r3, [r4]
  4d49f8:	e59350a0 	ldr	r5, [r3, #160]
  4d49fc:	ebff39c4 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4d4a00:	e1a00004 	mov	r0, r4
  4d4a04:	e1a0100d 	mov	r1, sp
  4d4a08:	e12fff35 	blx	r5
  4d4a0c:	eaffff1f 	b	4d4690 <_ZN8Airplane10spinWheelsEf+0x3b8>
  4d4a10:	e5d466c2 	ldrb	r6, [r4, #1730]
  4d4a14:	e3560000 	cmp	r6, #0	; 0x0
  4d4a18:	1affffc7 	bne	4d493c <_ZN8Airplane10spinWheelsEf+0x664>
  4d4a1c:	e5947024 	ldr	r7, [r4, #36]
  4d4a20:	ebfaf2e8 	bl	3915c8 <_Z14GetVideoDriverv>
  4d4a24:	e51f2370 	ldr	r2, [pc, #-880]	; 4d46bc <_ZN8Airplane10spinWheelsEf+0x3e4>
  4d4a28:	e28d6030 	add	r6, sp, #48	; 0x30
  4d4a2c:	e1a01007 	mov	r1, r7
  4d4a30:	e08f2002 	add	r2, pc, r2
  4d4a34:	e1a03000 	mov	r3, r0
  4d4a38:	e1a00006 	mov	r0, r6
  4d4a3c:	eb0be5c2 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4d4a40:	e59d3030 	ldr	r3, [sp, #48]
  4d4a44:	e3530000 	cmp	r3, #0	; 0x0
  4d4a48:	0a000013 	beq	4d4a9c <_ZN8Airplane10spinWheelsEf+0x7c4>
  4d4a4c:	e1a00006 	mov	r0, r6
  4d4a50:	ebfc8009 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4d4a54:	e2800004 	add	r0, r0, #4	; 0x4
  4d4a58:	ebfede6a 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  4d4a5c:	e51f13a4 	ldr	r1, [pc, #-932]	; 4d46c0 <_ZN8Airplane10spinWheelsEf+0x3e8>
  4d4a60:	e08f1001 	add	r1, pc, r1
  4d4a64:	eb09e598 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4d4a68:	e35000ff 	cmp	r0, #255	; 0xff
  4d4a6c:	e1a07000 	mov	r7, r0
  4d4a70:	0a000009 	beq	4d4a9c <_ZN8Airplane10spinWheelsEf+0x7c4>
  4d4a74:	e51f33b8 	ldr	r3, [pc, #-952]	; 4d46c4 <_ZN8Airplane10spinWheelsEf+0x3ec>
  4d4a78:	e7953003 	ldr	r3, [r5, r3]
  4d4a7c:	e5933000 	ldr	r3, [r3]
  4d4a80:	e5d33109 	ldrb	r3, [r3, #265]
  4d4a84:	e3530000 	cmp	r3, #0	; 0x0
  4d4a88:	02807006 	addeq	r7, r0, #6	; 0x6
  4d4a8c:	e1a00006 	mov	r0, r6
  4d4a90:	06ef7077 	uxtbeq	r7, r7
  4d4a94:	ebfc7ff8 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4d4a98:	e5c07008 	strb	r7, [r0, #8]
  4d4a9c:	e1a00006 	mov	r0, r6
  4d4aa0:	ebfc7fdf 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4d4aa4:	e2842e83 	add	r2, r4, #2096	; 0x830
  4d4aa8:	e282200c 	add	r2, r2, #12	; 0xc
  4d4aac:	edd27a00 	flds	s15, [r2]
  4d4ab0:	eaffffa0 	b	4d4938 <_ZN8Airplane10spinWheelsEf+0x660>
  4d4ab4:	e2841e86 	add	r1, r4, #2144	; 0x860
  4d4ab8:	e3002000 	movw	r2, #0	; 0x0
  4d4abc:	e3442080 	movt	r2, #16512	; 0x4080
  4d4ac0:	e2811008 	add	r1, r1, #8	; 0x8
  4d4ac4:	e1a00008 	mov	r0, r8
  4d4ac8:	eb01b27d 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4acc:	e3002000 	movw	r2, #0	; 0x0
  4d4ad0:	e3442080 	movt	r2, #16512	; 0x4080
  4d4ad4:	e1a00008 	mov	r0, r8
  4d4ad8:	e2841e89 	add	r1, r4, #2192	; 0x890
  4d4adc:	eb01b278 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d4ae0:	e5d436c2 	ldrb	r3, [r4, #1730]
  4d4ae4:	eddf7a4b 	flds	s15, [pc, #300]
  4d4ae8:	ee172a90 	fmrs	r2, s15
  4d4aec:	e3530000 	cmp	r3, #0	; 0x0
  4d4af0:	e584283c 	str	r2, [r4, #2108]
  4d4af4:	e3a03000 	mov	r3, #0	; 0x0
  4d4af8:	e5843838 	str	r3, [r4, #2104]
  4d4afc:	1afffe30 	bne	4d43c4 <_ZN8Airplane10spinWheelsEf+0xec>
  4d4b00:	e5947024 	ldr	r7, [r4, #36]
  4d4b04:	ebfaf2af 	bl	3915c8 <_Z14GetVideoDriverv>
  4d4b08:	e59f210c 	ldr	r2, [pc, #268]	; 4d4c1c <_ZN8Airplane10spinWheelsEf+0x944>
  4d4b0c:	e28d6030 	add	r6, sp, #48	; 0x30
  4d4b10:	e1a01007 	mov	r1, r7
  4d4b14:	e08f2002 	add	r2, pc, r2
  4d4b18:	e1a03000 	mov	r3, r0
  4d4b1c:	e1a00006 	mov	r0, r6
  4d4b20:	eb0be589 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4d4b24:	e59d3030 	ldr	r3, [sp, #48]
  4d4b28:	e3530000 	cmp	r3, #0	; 0x0
  4d4b2c:	0a000013 	beq	4d4b80 <_ZN8Airplane10spinWheelsEf+0x8a8>
  4d4b30:	e1a00006 	mov	r0, r6
  4d4b34:	ebfc7fd0 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4d4b38:	e2800004 	add	r0, r0, #4	; 0x4
  4d4b3c:	ebfede31 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  4d4b40:	e59f10d8 	ldr	r1, [pc, #216]	; 4d4c20 <_ZN8Airplane10spinWheelsEf+0x948>
  4d4b44:	e08f1001 	add	r1, pc, r1
  4d4b48:	eb09e55f 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4d4b4c:	e35000ff 	cmp	r0, #255	; 0xff
  4d4b50:	e1a07000 	mov	r7, r0
  4d4b54:	0a000009 	beq	4d4b80 <_ZN8Airplane10spinWheelsEf+0x8a8>
  4d4b58:	e59f30c4 	ldr	r3, [pc, #196]	; 4d4c24 <_ZN8Airplane10spinWheelsEf+0x94c>
  4d4b5c:	e7953003 	ldr	r3, [r5, r3]
  4d4b60:	e5933000 	ldr	r3, [r3]
  4d4b64:	e5d33109 	ldrb	r3, [r3, #265]
  4d4b68:	e3530000 	cmp	r3, #0	; 0x0
  4d4b6c:	02807006 	addeq	r7, r0, #6	; 0x6
  4d4b70:	e1a00006 	mov	r0, r6
  4d4b74:	06ef7077 	uxtbeq	r7, r7
  4d4b78:	ebfc7fbf 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4d4b7c:	e5c07008 	strb	r7, [r0, #8]
  4d4b80:	e1a00006 	mov	r0, r6
  4d4b84:	ebfc7fa6 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4d4b88:	e2843e83 	add	r3, r4, #2096	; 0x830
  4d4b8c:	e283300c 	add	r3, r3, #12	; 0xc
  4d4b90:	e5d466c2 	ldrb	r6, [r4, #1730]
  4d4b94:	edd37a00 	flds	s15, [r3]
  4d4b98:	eafffde3 	b	4d432c <_ZN8Airplane10spinWheelsEf+0x54>
  4d4b9c:	eb10eecd 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4d4ba0:	e59f1080 	ldr	r1, [pc, #128]	; 4d4c28 <_ZN8Airplane10spinWheelsEf+0x950>
  4d4ba4:	e30021df 	movw	r2, #479	; 0x1df
  4d4ba8:	e3a03001 	mov	r3, #1	; 0x1
  4d4bac:	e08f1001 	add	r1, pc, r1
  4d4bb0:	e1a07000 	mov	r7, r0
  4d4bb4:	e3a00f56 	mov	r0, #344	; 0x158
  4d4bb8:	ebfaddbb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d4bbc:	e1a01007 	mov	r1, r7
  4d4bc0:	e1a08000 	mov	r8, r0
  4d4bc4:	eb01ae91 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4d4bc8:	e5868000 	str	r8, [r6]
  4d4bcc:	eafffdcd 	b	4d4308 <_ZN8Airplane10spinWheelsEf+0x30>
  4d4bd0:	e2860008 	add	r0, r6, #8	; 0x8
  4d4bd4:	e3e01000 	mvn	r1, #0	; 0x0
  4d4bd8:	eb1ebcc0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4d4bdc:	e3500000 	cmp	r0, #0	; 0x0
  4d4be0:	cafffdf7 	bgt	4d43c4 <_ZN8Airplane10spinWheelsEf+0xec>
  4d4be4:	e1a00006 	mov	r0, r6
  4d4be8:	e3a01000 	mov	r1, #0	; 0x0
  4d4bec:	ebfadde3 	bl	38c380 <_Z10CustomFreePvi>
  4d4bf0:	eafffdf3 	b	4d43c4 <_ZN8Airplane10spinWheelsEf+0xec>
  4d4bf4:	e2880008 	add	r0, r8, #8	; 0x8
  4d4bf8:	e3e01000 	mvn	r1, #0	; 0x0
  4d4bfc:	eb1ebcb7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4d4c00:	e3500000 	cmp	r0, #0	; 0x0
  4d4c04:	cafffddf 	bgt	4d4388 <_ZN8Airplane10spinWheelsEf+0xb0>
  4d4c08:	e1a00008 	mov	r0, r8
  4d4c0c:	e1a01006 	mov	r1, r6
  4d4c10:	ebfaddda 	bl	38c380 <_Z10CustomFreePvi>
  4d4c14:	eafffddb 	b	4d4388 <_ZN8Airplane10spinWheelsEf+0xb0>
  4d4c18:	00000000 	.word	0x00000000
  4d4c1c:	0086ea2c 	.word	0x0086ea2c
  4d4c20:	0086ea1c 	.word	0x0086ea1c
  4d4c24:	000019f8 	.word	0x000019f8
  4d4c28:	0085538c 	.word	0x0085538c
