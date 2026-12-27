/* _ZN6Parrot6UpdateEi
 * Parrot::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14977
 * Address: 0x004f92f0  Size: 0x2ec
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14977
 * Status: analysis listing
 */

004f92f0 <_ZN6Parrot6UpdateEi>:
  4f92f0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4f92f4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4f92f8:	e24dd094 	sub	sp, sp, #148	; 0x94
  4f92fc:	e1a04000 	mov	r4, r0
  4f9300:	e1a07001 	mov	r7, r1
  4f9304:	ebfff542 	bl	4f6814 <_ZN10GameObject6UpdateEi>
  4f9308:	e59f32b8 	ldr	r3, [pc, #696]	; 4f95c8 <_ZN6Parrot6UpdateEi+0x2d8>
  4f930c:	e79f6003 	ldr	r6, [pc, r3]
  4f9310:	e5965000 	ldr	r5, [r6]
  4f9314:	e3550000 	cmp	r5, #0	; 0x0
  4f9318:	0a00009a 	beq	4f9588 <_ZN6Parrot6UpdateEi+0x298>
  4f931c:	e5d430ec 	ldrb	r3, [r4, #236]
  4f9320:	e3530000 	cmp	r3, #0	; 0x0
  4f9324:	1a000033 	bne	4f93f8 <_ZN6Parrot6UpdateEi+0x108>
  4f9328:	e5943008 	ldr	r3, [r4, #8]
  4f932c:	e3130002 	tst	r3, #2	; 0x2
  4f9330:	0a000030 	beq	4f93f8 <_ZN6Parrot6UpdateEi+0x108>
  4f9334:	ee077a90 	fmsr	s15, r7
  4f9338:	eef86ae7 	fsitos	s13, s15
  4f933c:	ed9f7a9e 	flds	s14, [pc, #632]
  4f9340:	edd47a4e 	flds	s15, [r4, #312]
  4f9344:	e28d0084 	add	r0, sp, #132	; 0x84
  4f9348:	e1a01004 	mov	r1, r4
  4f934c:	e5943000 	ldr	r3, [r4]
  4f9350:	ee467a87 	fmacs	s15, s13, s14
  4f9354:	eef57ac0 	fcmpezs	s15
  4f9358:	edc47a4e 	fsts	s15, [r4, #312]
  4f935c:	eef1fa10 	fmstat
  4f9360:	4ddf7a96 	fldsmi	s15, [pc, #600]
  4f9364:	4dc47a4e 	fstsmi	s15, [r4, #312]
  4f9368:	e1a0e00f 	mov	lr, pc
  4f936c:	e593f06c 	ldr	pc, [r3, #108]
  4f9370:	e59f3254 	ldr	r3, [pc, #596]	; 4f95cc <_ZN6Parrot6UpdateEi+0x2dc>
  4f9374:	e28d0078 	add	r0, sp, #120	; 0x78
  4f9378:	eddd8a21 	flds	s17, [sp, #132]
  4f937c:	e79f6003 	ldr	r6, [pc, r3]
  4f9380:	ed9d8a22 	flds	s16, [sp, #136]
  4f9384:	ed9d9a23 	flds	s18, [sp, #140]
  4f9388:	e5963000 	ldr	r3, [r6]
  4f938c:	e1a01003 	mov	r1, r3
  4f9390:	e5933000 	ldr	r3, [r3]
  4f9394:	e1a0e00f 	mov	lr, pc
  4f9398:	e593f06c 	ldr	pc, [r3, #108]
  4f939c:	eddd7a1f 	flds	s15, [sp, #124]
  4f93a0:	ee388a67 	fsubs	s16, s16, s15
  4f93a4:	eddd6a1e 	flds	s13, [sp, #120]
  4f93a8:	e5943108 	ldr	r3, [r4, #264]
  4f93ac:	e0030393 	mul	r3, r3, r3
  4f93b0:	ee073a10 	fmsr	s14, r3
  4f93b4:	ee687a08 	fmuls	s15, s16, s16
  4f93b8:	ee788ae6 	fsubs	s17, s17, s13
  4f93bc:	eddd6a20 	flds	s13, [sp, #128]
  4f93c0:	ee487aa8 	fmacs	s15, s17, s17
  4f93c4:	ee399a66 	fsubs	s18, s18, s13
  4f93c8:	ee497a09 	fmacs	s15, s18, s18
  4f93cc:	eeb87ac7 	fsitos	s14, s14
  4f93d0:	eeb47ae7 	fcmpes	s14, s15
  4f93d4:	eef1fa10 	fmstat
  4f93d8:	ca000013 	bgt	4f942c <_ZN6Parrot6UpdateEi+0x13c>
  4f93dc:	ed9f7a78 	flds	s14, [pc, #480]
  4f93e0:	eef47ac7 	fcmpes	s15, s14
  4f93e4:	eef1fa10 	fmstat
  4f93e8:	4a00003a 	bmi	4f94d8 <_ZN6Parrot6UpdateEi+0x1e8>
  4f93ec:	e28dd094 	add	sp, sp, #148	; 0x94
  4f93f0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4f93f4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4f93f8:	e1a00005 	mov	r0, r5
  4f93fc:	e2841e11 	add	r1, r4, #272	; 0x110
  4f9400:	eb0123f6 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f9404:	e3500000 	cmp	r0, #0	; 0x0
  4f9408:	0afffff7 	beq	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f940c:	e5943008 	ldr	r3, [r4, #8]
  4f9410:	e3130002 	tst	r3, #2	; 0x2
  4f9414:	1afffff4 	bne	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f9418:	e1a00004 	mov	r0, r4
  4f941c:	eb000174 	bl	4f99f4 <_ZN6Parrot14_cleanupSoundsEv>
  4f9420:	eddf7a66 	flds	s15, [pc, #408]
  4f9424:	edc47a4e 	fsts	s15, [r4, #312]
  4f9428:	eaffffef 	b	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f942c:	e5967000 	ldr	r7, [r6]
  4f9430:	e1a01004 	mov	r1, r4
  4f9434:	e28d806c 	add	r8, sp, #108	; 0x6c
  4f9438:	ed9f8a60 	flds	s16, [pc, #384]
  4f943c:	e1a00007 	mov	r0, r7
  4f9440:	ebfeef0c 	bl	4b5078 <_ZN6Player20setClosestGameObjectEP10GameObject>
  4f9444:	e5943008 	ldr	r3, [r4, #8]
  4f9448:	e1a00004 	mov	r0, r4
  4f944c:	e3c33004 	bic	r3, r3, #4	; 0x4
  4f9450:	e5843008 	str	r3, [r4, #8]
  4f9454:	e5973960 	ldr	r3, [r7, #2400]
  4f9458:	e3a07001 	mov	r7, #1	; 0x1
  4f945c:	e1540003 	cmp	r4, r3
  4f9460:	03a02000 	moveq	r2, #0	; 0x0
  4f9464:	05963000 	ldreq	r3, [r6]
  4f9468:	e28d6038 	add	r6, sp, #56	; 0x38
  4f946c:	05832960 	streq	r2, [r3, #2400]
  4f9470:	e5c470ec 	strb	r7, [r4, #236]
  4f9474:	eb00015e 	bl	4f99f4 <_ZN6Parrot14_cleanupSoundsEv>
  4f9478:	e1a00008 	mov	r0, r8
  4f947c:	e1a01004 	mov	r1, r4
  4f9480:	e5943000 	ldr	r3, [r4]
  4f9484:	e1a0e00f 	mov	lr, pc
  4f9488:	e593f06c 	ldr	pc, [r3, #108]
  4f948c:	e59f213c 	ldr	r2, [pc, #316]	; 4f95d0 <_ZN6Parrot6UpdateEi+0x2e0>
  4f9490:	e1a01005 	mov	r1, r5
  4f9494:	e1a03008 	mov	r3, r8
  4f9498:	e08f2002 	add	r2, pc, r2
  4f949c:	e1a00006 	mov	r0, r6
  4f94a0:	e3a05000 	mov	r5, #0	; 0x0
  4f94a4:	e88d00a0 	stm	sp, {r5, r7}
  4f94a8:	ed8d8a02 	fsts	s16, [sp, #8]
  4f94ac:	eb008f6d 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f94b0:	e1a00006 	mov	r0, r6
  4f94b4:	eb107ccf 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f94b8:	ed848a4e 	fsts	s16, [r4, #312]
  4f94bc:	e1a00004 	mov	r0, r4
  4f94c0:	e1a02005 	mov	r2, r5
  4f94c4:	e5943000 	ldr	r3, [r4]
  4f94c8:	e3a01003 	mov	r1, #3	; 0x3
  4f94cc:	e1a0e00f 	mov	lr, pc
  4f94d0:	e593f128 	ldr	pc, [r3, #296]
  4f94d4:	eaffffc4 	b	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f94d8:	e2846e11 	add	r6, r4, #272	; 0x110
  4f94dc:	e1a00005 	mov	r0, r5
  4f94e0:	e1a01006 	mov	r1, r6
  4f94e4:	eb0123bd 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4f94e8:	e2507000 	subs	r7, r0, #0	; 0x0
  4f94ec:	1affffbe 	bne	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f94f0:	edd47a4e 	flds	s15, [r4, #312]
  4f94f4:	eef57a40 	fcmpzs	s15
  4f94f8:	eef1fa10 	fmstat
  4f94fc:	1affffba 	bne	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f9500:	e28da060 	add	sl, sp, #96	; 0x60
  4f9504:	e1a01004 	mov	r1, r4
  4f9508:	e1a0000a 	mov	r0, sl
  4f950c:	e5943000 	ldr	r3, [r4]
  4f9510:	e1a0e00f 	mov	lr, pc
  4f9514:	e593f06c 	ldr	pc, [r3, #108]
  4f9518:	e59f20b4 	ldr	r2, [pc, #180]	; 4f95d4 <_ZN6Parrot6UpdateEi+0x2e4>
  4f951c:	e28d8010 	add	r8, sp, #16	; 0x10
  4f9520:	e1a0300a 	mov	r3, sl
  4f9524:	e08f2002 	add	r2, pc, r2
  4f9528:	e1a01005 	mov	r1, r5
  4f952c:	e1a00008 	mov	r0, r8
  4f9530:	eddf7a22 	flds	s15, [pc, #136]
  4f9534:	e3a0c001 	mov	ip, #1	; 0x1
  4f9538:	edcd7a02 	fsts	s15, [sp, #8]
  4f953c:	e88d1080 	stm	sp, {r7, ip}
  4f9540:	eb008f48 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f9544:	e1a01008 	mov	r1, r8
  4f9548:	e1a00006 	mov	r0, r6
  4f954c:	eb107d0c 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4f9550:	e1a00008 	mov	r0, r8
  4f9554:	eb107ca7 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f9558:	ebfea5db 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4f955c:	e30a3aab 	movw	r3, #43691	; 0xaaab
  4f9560:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  4f9564:	e0c32093 	smull	r2, r3, r3, r0
  4f9568:	e0433fc0 	sub	r3, r3, r0, asr #31
  4f956c:	e0833083 	add	r3, r3, r3, lsl #1
  4f9570:	e0400083 	sub	r0, r0, r3, lsl #1
  4f9574:	e2800002 	add	r0, r0, #2	; 0x2
  4f9578:	ee070a90 	fmsr	s15, r0
  4f957c:	eef87ae7 	fsitos	s15, s15
  4f9580:	edc47a4e 	fsts	s15, [r4, #312]
  4f9584:	eaffff98 	b	4f93ec <_ZN6Parrot6UpdateEi+0xfc>
  4f9588:	eb105c52 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4f958c:	e59f1044 	ldr	r1, [pc, #68]	; 4f95d8 <_ZN6Parrot6UpdateEi+0x2e8>
  4f9590:	e30021df 	movw	r2, #479	; 0x1df
  4f9594:	e3a03001 	mov	r3, #1	; 0x1
  4f9598:	e08f1001 	add	r1, pc, r1
  4f959c:	e1a08000 	mov	r8, r0
  4f95a0:	e3a00f56 	mov	r0, #344	; 0x158
  4f95a4:	ebfa4b40 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f95a8:	e1a01008 	mov	r1, r8
  4f95ac:	e1a05000 	mov	r5, r0
  4f95b0:	eb011c16 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4f95b4:	e5865000 	str	r5, [r6]
  4f95b8:	eaffff57 	b	4f931c <_ZN6Parrot6UpdateEi+0x2c>
  4f95bc:	ba83126f 	.word	0xba83126f
  4f95c0:	00000000 	.word	0x00000000
  4f95c4:	4dbebc20 	.word	0x4dbebc20
  4f95c8:	0098dc6c 	.word	0x0098dc6c
  4f95cc:	0098f870 	.word	0x0098f870
  4f95d0:	0084a868 	.word	0x0084a868
  4f95d4:	0084a7ec 	.word	0x0084a7ec
  4f95d8:	008309a0 	.word	0x008309a0
