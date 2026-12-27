/* _ZN9Character11moveCoveredEff
 * Character::moveCovered(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30154
 * Address: 0x0057b2d0  Size: 0x2b8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30154
 * Status: analysis listing
 */

0057b2d0 <_ZN9Character11moveCoveredEff>:
  57b2d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57b2d4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  57b2d8:	e24dd030 	sub	sp, sp, #48	; 0x30
  57b2dc:	e5903000 	ldr	r3, [r0]
  57b2e0:	e1a04000 	mov	r4, r0
  57b2e4:	e1a06001 	mov	r6, r1
  57b2e8:	e1a05002 	mov	r5, r2
  57b2ec:	e1a0e00f 	mov	lr, pc
  57b2f0:	e593f144 	ldr	pc, [r3, #324]
  57b2f4:	e3500000 	cmp	r0, #0	; 0x0
  57b2f8:	0a000002 	beq	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b2fc:	e5d43aad 	ldrb	r3, [r4, #2733]
  57b300:	e3530000 	cmp	r3, #0	; 0x0
  57b304:	0a000002 	beq	57b314 <_ZN9Character11moveCoveredEff+0x44>
  57b308:	e28dd030 	add	sp, sp, #48	; 0x30
  57b30c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  57b310:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  57b314:	e284806c 	add	r8, r4, #108	; 0x6c
  57b318:	e3a01096 	mov	r1, #150	; 0x96
  57b31c:	e1a00008 	mov	r0, r8
  57b320:	ebfd4816 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57b324:	e3500000 	cmp	r0, #0	; 0x0
  57b328:	1afffff6 	bne	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b32c:	e59f224c 	ldr	r2, [pc, #588]	; 57b580 <_ZN9Character11moveCoveredEff+0x2b0>
  57b330:	e3073abc 	movw	r3, #31420	; 0x7abc
  57b334:	e3403001 	movt	r3, #1	; 0x1
  57b338:	e79f2002 	ldr	r2, [pc, r2]
  57b33c:	e5922000 	ldr	r2, [r2]
  57b340:	e7923003 	ldr	r3, [r2, r3]
  57b344:	e593301c 	ldr	r3, [r3, #28]
  57b348:	e1a00003 	mov	r0, r3
  57b34c:	e5933000 	ldr	r3, [r3]
  57b350:	e1a0e00f 	mov	lr, pc
  57b354:	e593f010 	ldr	pc, [r3, #16]
  57b358:	e59439cc 	ldr	r3, [r4, #2508]
  57b35c:	e2833f4b 	add	r3, r3, #300	; 0x12c
  57b360:	e1500003 	cmp	r0, r3
  57b364:	3affffe7 	bcc	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b368:	e1a00008 	mov	r0, r8
  57b36c:	e3a01090 	mov	r1, #144	; 0x90
  57b370:	ebfd4802 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57b374:	e3500000 	cmp	r0, #0	; 0x0
  57b378:	1a000019 	bne	57b3e4 <_ZN9Character11moveCoveredEff+0x114>
  57b37c:	e1a01005 	mov	r1, r5
  57b380:	e1a00004 	mov	r0, r4
  57b384:	ebfffdf1 	bl	57ab50 <_ZN9Character14calculateScaleEf>
  57b388:	e3a01001 	mov	r1, #1	; 0x1
  57b38c:	e1a07000 	mov	r7, r0
  57b390:	e1a00008 	mov	r0, r8
  57b394:	ebfd47f9 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57b398:	e3500000 	cmp	r0, #0	; 0x0
  57b39c:	0a000016 	beq	57b3fc <_ZN9Character11moveCoveredEff+0x12c>
  57b3a0:	e5d41556 	ldrb	r1, [r4, #1366]
  57b3a4:	e3a075fe 	mov	r7, #1065353216	; 0x3f800000
  57b3a8:	e3a03001 	mov	r3, #1	; 0x1
  57b3ac:	e5c43555 	strb	r3, [r4, #1365]
  57b3b0:	e3510000 	cmp	r1, #0	; 0x0
  57b3b4:	13a01052 	movne	r1, #82	; 0x52
  57b3b8:	03a01054 	moveq	r1, #84	; 0x54
  57b3bc:	e59fc1c0 	ldr	ip, [pc, #448]	; 57b584 <_ZN9Character11moveCoveredEff+0x2b4>
  57b3c0:	e1a00004 	mov	r0, r4
  57b3c4:	e1a02007 	mov	r2, r7
  57b3c8:	e3a0307d 	mov	r3, #125	; 0x7d
  57b3cc:	e79fc00c 	ldr	ip, [pc, ip]
  57b3d0:	e58dc000 	str	ip, [sp]
  57b3d4:	e3a0c000 	mov	ip, #0	; 0x0
  57b3d8:	e58dc004 	str	ip, [sp, #4]
  57b3dc:	ebffefa7 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57b3e0:	eaffffc8 	b	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b3e4:	e1a00008 	mov	r0, r8
  57b3e8:	e3a01001 	mov	r1, #1	; 0x1
  57b3ec:	ebfd482b 	bl	4cd4a0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  57b3f0:	e3500000 	cmp	r0, #0	; 0x0
  57b3f4:	0affffc3 	beq	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b3f8:	eaffffdf 	b	57b37c <_ZN9Character11moveCoveredEff+0xac>
  57b3fc:	eddf7a5a 	flds	s15, [pc, #360]
  57b400:	ee075a10 	fmsr	s14, r5
  57b404:	eeb47ae7 	fcmpes	s14, s15
  57b408:	eef1fa10 	fmstat
  57b40c:	ba000034 	blt	57b4e4 <_ZN9Character11moveCoveredEff+0x214>
  57b410:	ee076a90 	fmsr	s15, r6
  57b414:	ed9f7a55 	flds	s14, [pc, #340]
  57b418:	ee377ac7 	fsubs	s14, s15, s14
  57b41c:	eddf8a54 	flds	s17, [pc, #336]
  57b420:	edcd8a09 	fsts	s17, [sp, #36]
  57b424:	edcd8a0a 	fsts	s17, [sp, #40]
  57b428:	edcd8a0b 	fsts	s17, [sp, #44]
  57b42c:	eef67a00 	fconsts	s15, #96
  57b430:	ee278a27 	fmuls	s16, s14, s15
  57b434:	ee180a10 	fmrs	r0, s16
  57b438:	ebf7d782 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  57b43c:	ee090a10 	fmsr	s18, r0
  57b440:	ee180a10 	fmrs	r0, s16
  57b444:	ebf7d692 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  57b448:	ee298a28 	fmuls	s16, s18, s17
  57b44c:	e2842e59 	add	r2, r4, #1424	; 0x590
  57b450:	e28d1008 	add	r1, sp, #8	; 0x8
  57b454:	e2822008 	add	r2, r2, #8	; 0x8
  57b458:	ed8d9a04 	fsts	s18, [sp, #16]
  57b45c:	ed8d8a03 	fsts	s16, [sp, #12]
  57b460:	ed8d8a02 	fsts	s16, [sp, #8]
  57b464:	e58d0014 	str	r0, [sp, #20]
  57b468:	e28d0018 	add	r0, sp, #24	; 0x18
  57b46c:	ebf83795 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  57b470:	e28d0024 	add	r0, sp, #36	; 0x24
  57b474:	eddd7a06 	flds	s15, [sp, #24]
  57b478:	edcd8a0b 	fsts	s17, [sp, #44]
  57b47c:	edcd7a09 	fsts	s15, [sp, #36]
  57b480:	eddd7a07 	flds	s15, [sp, #28]
  57b484:	edcd7a0a 	fsts	s15, [sp, #40]
  57b488:	ebf9e4d2 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57b48c:	e2843d16 	add	r3, r4, #1408	; 0x580
  57b490:	ed9d7a0a 	flds	s14, [sp, #40]
  57b494:	e2833004 	add	r3, r3, #4	; 0x4
  57b498:	edd37a00 	flds	s15, [r3]
  57b49c:	ee677a27 	fmuls	s15, s14, s15
  57b4a0:	e2843d16 	add	r3, r4, #1408	; 0x580
  57b4a4:	ed9d6a09 	flds	s12, [sp, #36]
  57b4a8:	edd36a00 	flds	s13, [r3]
  57b4ac:	e2843d16 	add	r3, r4, #1408	; 0x580
  57b4b0:	e2833008 	add	r3, r3, #8	; 0x8
  57b4b4:	ed937a00 	flds	s14, [r3]
  57b4b8:	ee467a26 	fmacs	s15, s12, s13
  57b4bc:	eddd6a0b 	flds	s13, [sp, #44]
  57b4c0:	ee467a87 	fmacs	s15, s13, s14
  57b4c4:	ed9f7a2b 	flds	s14, [pc, #172]
  57b4c8:	eef47ac7 	fcmpes	s15, s14
  57b4cc:	eef1fa10 	fmstat
  57b4d0:	ca00000f 	bgt	57b514 <_ZN9Character11moveCoveredEff+0x244>
  57b4d4:	ed9f7a28 	flds	s14, [pc, #160]
  57b4d8:	eef47ac7 	fcmpes	s15, s14
  57b4dc:	eef1fa10 	fmstat
  57b4e0:	4a00000b 	bmi	57b514 <_ZN9Character11moveCoveredEff+0x244>
  57b4e4:	ee075a10 	fmsr	s14, r5
  57b4e8:	eeb57ac0 	fcmpezs	s14
  57b4ec:	eef1fa10 	fmstat
  57b4f0:	ca000010 	bgt	57b538 <_ZN9Character11moveCoveredEff+0x268>
  57b4f4:	e5d41556 	ldrb	r1, [r4, #1366]
  57b4f8:	e3a03001 	mov	r3, #1	; 0x1
  57b4fc:	e3a075fe 	mov	r7, #1065353216	; 0x3f800000
  57b500:	e5c43557 	strb	r3, [r4, #1367]
  57b504:	e3510000 	cmp	r1, #0	; 0x0
  57b508:	13a01052 	movne	r1, #82	; 0x52
  57b50c:	03a01054 	moveq	r1, #84	; 0x54
  57b510:	eaffffa9 	b	57b3bc <_ZN9Character11moveCoveredEff+0xec>
  57b514:	e1a00004 	mov	r0, r4
  57b518:	ebffbdf9 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57b51c:	e3500000 	cmp	r0, #0	; 0x0
  57b520:	0affff78 	beq	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b524:	e1a00004 	mov	r0, r4
  57b528:	e5943000 	ldr	r3, [r4]
  57b52c:	e1a0e00f 	mov	lr, pc
  57b530:	e593f20c 	ldr	pc, [r3, #524]
  57b534:	eaffff73 	b	57b308 <_ZN9Character11moveCoveredEff+0x38>
  57b538:	e1a00004 	mov	r0, r4
  57b53c:	ebffbdf0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57b540:	e3500000 	cmp	r0, #0	; 0x0
  57b544:	1a000004 	bne	57b55c <_ZN9Character11moveCoveredEff+0x28c>
  57b548:	e5d41556 	ldrb	r1, [r4, #1366]
  57b54c:	e3510000 	cmp	r1, #0	; 0x0
  57b550:	13a010d8 	movne	r1, #216	; 0xd8
  57b554:	03a010da 	moveq	r1, #218	; 0xda
  57b558:	eaffff97 	b	57b3bc <_ZN9Character11moveCoveredEff+0xec>
  57b55c:	e1a01006 	mov	r1, r6
  57b560:	e1a00004 	mov	r0, r4
  57b564:	ebffc477 	bl	56c748 <_ZN9Character28updateCoverMovementDirectionEf>
  57b568:	eafffff6 	b	57b548 <_ZN9Character11moveCoveredEff+0x278>
  57b56c:	3f4ccccd 	.word	0x3f4ccccd
  57b570:	40490fdb 	.word	0x40490fdb
  57b574:	00000000 	.word	0x00000000
  57b578:	3f708fb2 	.word	0x3f708fb2
  57b57c:	bf708fb3 	.word	0xbf708fb3
  57b580:	0090e94c 	.word	0x0090e94c
  57b584:	0090c418 	.word	0x0090c418
