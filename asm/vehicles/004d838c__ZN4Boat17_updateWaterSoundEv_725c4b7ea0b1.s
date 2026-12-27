/* _ZN4Boat17_updateWaterSoundEv
 * Boat::_updateWaterSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14791
 * Address: 0x004d838c  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 14791
 * Status: analysis listing
 */

004d838c <_ZN4Boat17_updateWaterSoundEv>:
  4d838c:	e59f323c 	ldr	r3, [pc, #572]	; 4d85d0 <_ZN4Boat17_updateWaterSoundEv+0x244>
  4d8390:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4d8394:	ed2d8b02 	vstmdb	sp!, {d8}
  4d8398:	e79f6003 	ldr	r6, [pc, r3]
  4d839c:	e24dd044 	sub	sp, sp, #68	; 0x44
  4d83a0:	e1a04000 	mov	r4, r0
  4d83a4:	e5965000 	ldr	r5, [r6]
  4d83a8:	e3550000 	cmp	r5, #0	; 0x0
  4d83ac:	0a000071 	beq	4d8578 <_ZN4Boat17_updateWaterSoundEv+0x1ec>
  4d83b0:	e594302c 	ldr	r3, [r4, #44]
  4d83b4:	e3a01006 	mov	r1, #6	; 0x6
  4d83b8:	e5930094 	ldr	r0, [r3, #148]
  4d83bc:	ebfbde35 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4d83c0:	e5943000 	ldr	r3, [r4]
  4d83c4:	e1a01004 	mov	r1, r4
  4d83c8:	e1a06000 	mov	r6, r0
  4d83cc:	e28d0034 	add	r0, sp, #52	; 0x34
  4d83d0:	e1a0e00f 	mov	lr, pc
  4d83d4:	e593f06c 	ldr	pc, [r3, #108]
  4d83d8:	eef07a00 	fconsts	s15, #0
  4d83dc:	ed947a26 	flds	s14, [r4, #152]
  4d83e0:	eddd6a0f 	flds	s13, [sp, #60]
  4d83e4:	eeb47ae7 	fcmpes	s14, s15
  4d83e8:	eef1fa10 	fmstat
  4d83ec:	da000009 	ble	4d8418 <_ZN4Boat17_updateWaterSoundEv+0x8c>
  4d83f0:	e59437d0 	ldr	r3, [r4, #2000]
  4d83f4:	e3530000 	cmp	r3, #0	; 0x0
  4d83f8:	da000006 	ble	4d8418 <_ZN4Boat17_updateWaterSoundEv+0x8c>
  4d83fc:	e59437dc 	ldr	r3, [r4, #2012]
  4d8400:	e5932000 	ldr	r2, [r3]
  4d8404:	e59f31c8 	ldr	r3, [pc, #456]	; 4d85d4 <_ZN4Boat17_updateWaterSoundEv+0x248>
  4d8408:	e79f3003 	ldr	r3, [pc, r3]
  4d840c:	e5933000 	ldr	r3, [r3]
  4d8410:	e1520003 	cmp	r2, r3
  4d8414:	0a000006 	beq	4d8434 <_ZN4Boat17_updateWaterSoundEv+0xa8>
  4d8418:	e1a00005 	mov	r0, r5
  4d841c:	e2841e85 	add	r1, r4, #2128	; 0x850
  4d8420:	e3a02000 	mov	r2, #0	; 0x0
  4d8424:	eb01a426 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d8428:	e28dd044 	add	sp, sp, #68	; 0x44
  4d842c:	ecbd8b02 	vldmia	sp!, {d8}
  4d8430:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d8434:	e3560000 	cmp	r6, #0	; 0x0
  4d8438:	0afffff6 	beq	4d8418 <_ZN4Boat17_updateWaterSoundEv+0x8c>
  4d843c:	eef56ac0 	fcmpezs	s13
  4d8440:	eef1fa10 	fmstat
  4d8444:	5afffff3 	bpl	4d8418 <_ZN4Boat17_updateWaterSoundEv+0x8c>
  4d8448:	ee777a67 	fsubs	s15, s14, s15
  4d844c:	ed9f7a59 	flds	s14, [pc, #356]
  4d8450:	ee278a87 	fmuls	s16, s15, s14
  4d8454:	eef78a00 	fconsts	s17, #112
  4d8458:	eeb48ae8 	fcmpes	s16, s17
  4d845c:	eef1fa10 	fmstat
  4d8460:	ca000051 	bgt	4d85ac <_ZN4Boat17_updateWaterSoundEv+0x220>
  4d8464:	eeb58ac0 	fcmpezs	s16
  4d8468:	eef1fa10 	fmstat
  4d846c:	5a000018 	bpl	4d84d4 <_ZN4Boat17_updateWaterSoundEv+0x148>
  4d8470:	ed9f8a51 	flds	s16, [pc, #324]
  4d8474:	ed9f7a51 	flds	s14, [pc, #324]
  4d8478:	ee277a87 	fmuls	s14, s15, s14
  4d847c:	eddf8a50 	flds	s17, [pc, #320]
  4d8480:	eef47a00 	fconsts	s15, #64
  4d8484:	ee478a27 	fmacs	s17, s14, s15
  4d8488:	e2844e85 	add	r4, r4, #2128	; 0x850
  4d848c:	e1a00005 	mov	r0, r5
  4d8490:	e1a01004 	mov	r1, r4
  4d8494:	eb01a7d1 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d8498:	e3500000 	cmp	r0, #0	; 0x0
  4d849c:	0a000016 	beq	4d84fc <_ZN4Boat17_updateWaterSoundEv+0x170>
  4d84a0:	e1a00005 	mov	r0, r5
  4d84a4:	eb01a813 	bl	5424f8 <_ZNK12SoundManager12getSfxVolumeEv>
  4d84a8:	e1a01004 	mov	r1, r4
  4d84ac:	ee070a10 	fmsr	s14, r0
  4d84b0:	ee677a08 	fmuls	s15, s14, s16
  4d84b4:	e1a00005 	mov	r0, r5
  4d84b8:	ee172a90 	fmrs	r2, s15
  4d84bc:	eb01a7d6 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d84c0:	e1a00005 	mov	r0, r5
  4d84c4:	e1a01004 	mov	r1, r4
  4d84c8:	ee182a90 	fmrs	r2, s17
  4d84cc:	eb01a8af 	bl	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
  4d84d0:	eaffffd4 	b	4d8428 <_ZN4Boat17_updateWaterSoundEv+0x9c>
  4d84d4:	eeb48a68 	fcmps	s16, s17
  4d84d8:	eef1fa10 	fmstat
  4d84dc:	1a00001a 	bne	4d854c <_ZN4Boat17_updateWaterSoundEv+0x1c0>
  4d84e0:	e2844e85 	add	r4, r4, #2128	; 0x850
  4d84e4:	e1a00005 	mov	r0, r5
  4d84e8:	e1a01004 	mov	r1, r4
  4d84ec:	eddf8a35 	flds	s17, [pc, #212]
  4d84f0:	eb01a7ba 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d84f4:	e3500000 	cmp	r0, #0	; 0x0
  4d84f8:	1affffe8 	bne	4d84a0 <_ZN4Boat17_updateWaterSoundEv+0x114>
  4d84fc:	e1a00005 	mov	r0, r5
  4d8500:	e1a01004 	mov	r1, r4
  4d8504:	eb01ad02 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4d8508:	e3500000 	cmp	r0, #0	; 0x0
  4d850c:	1affffe3 	bne	4d84a0 <_ZN4Boat17_updateWaterSoundEv+0x114>
  4d8510:	e59f20c0 	ldr	r2, [pc, #192]	; 4d85d8 <_ZN4Boat17_updateWaterSoundEv+0x24c>
  4d8514:	e28d6008 	add	r6, sp, #8	; 0x8
  4d8518:	e3a03001 	mov	r3, #1	; 0x1
  4d851c:	e1a00006 	mov	r0, r6
  4d8520:	e08f2002 	add	r2, pc, r2
  4d8524:	e1a01005 	mov	r1, r5
  4d8528:	eddf7a23 	flds	s15, [pc, #140]
  4d852c:	edcd7a00 	fsts	s15, [sp]
  4d8530:	eb01131e 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d8534:	e1a00004 	mov	r0, r4
  4d8538:	e1a01006 	mov	r1, r6
  4d853c:	eb110110 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d8540:	e1a00006 	mov	r0, r6
  4d8544:	eb1100ab 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d8548:	eaffffd4 	b	4d84a0 <_ZN4Boat17_updateWaterSoundEv+0x114>
  4d854c:	eeb67a00 	fconsts	s14, #96
  4d8550:	eeb48ac7 	fcmpes	s16, s14
  4d8554:	eef1fa10 	fmstat
  4d8558:	4affffc5 	bmi	4d8474 <_ZN4Boat17_updateWaterSoundEv+0xe8>
  4d855c:	eeb27a00 	fconsts	s14, #32
  4d8560:	eddf6a19 	flds	s13, [pc, #100]
  4d8564:	ee777ac7 	fsubs	s15, s15, s14
  4d8568:	ee277aa6 	fmuls	s14, s15, s13
  4d856c:	eef47a00 	fconsts	s15, #64
  4d8570:	ee478a27 	fmacs	s17, s14, s15
  4d8574:	eaffffc3 	b	4d8488 <_ZN4Boat17_updateWaterSoundEv+0xfc>
  4d8578:	eb10e056 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4d857c:	e59f1058 	ldr	r1, [pc, #88]	; 4d85dc <_ZN4Boat17_updateWaterSoundEv+0x250>
  4d8580:	e30021df 	movw	r2, #479	; 0x1df
  4d8584:	e3a03001 	mov	r3, #1	; 0x1
  4d8588:	e08f1001 	add	r1, pc, r1
  4d858c:	e1a07000 	mov	r7, r0
  4d8590:	e3a00f56 	mov	r0, #344	; 0x158
  4d8594:	ebfacf44 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d8598:	e1a01007 	mov	r1, r7
  4d859c:	e1a05000 	mov	r5, r0
  4d85a0:	eb01a01a 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4d85a4:	e5865000 	str	r5, [r6]
  4d85a8:	eaffff80 	b	4d83b0 <_ZN4Boat17_updateWaterSoundEv+0x24>
  4d85ac:	eeb08a68 	fcpys	s16, s17
  4d85b0:	eddf8a04 	flds	s17, [pc, #16]
  4d85b4:	eaffffb3 	b	4d8488 <_ZN4Boat17_updateWaterSoundEv+0xfc>
  4d85b8:	3d800000 	.word	0x3d800000
  4d85bc:	00000000 	.word	0x00000000
  4d85c0:	3e99999a 	.word	0x3e99999a
  4d85c4:	3f333333 	.word	0x3f333333
  4d85c8:	3f8ccccd 	.word	0x3f8ccccd
  4d85cc:	3dccccd0 	.word	0x3dccccd0
  4d85d0:	009aebe0 	.word	0x009aebe0
  4d85d4:	009b07e4 	.word	0x009b07e4
  4d85d8:	0086b08c 	.word	0x0086b08c
  4d85dc:	008519b0 	.word	0x008519b0
