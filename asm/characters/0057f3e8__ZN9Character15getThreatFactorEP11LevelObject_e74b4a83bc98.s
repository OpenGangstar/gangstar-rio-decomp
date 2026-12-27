/* _ZN9Character15getThreatFactorEP11LevelObject
 * Character::getThreatFactor(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31389
 * Address: 0x0057f3e8  Size: 0x27c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 31389
 * Status: analysis listing
 */

0057f3e8 <_ZN9Character15getThreatFactorEP11LevelObject>:
  57f3e8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  57f3ec:	ed2d8b02 	vstmdb	sp!, {d8}
  57f3f0:	e1a05000 	mov	r5, r0
  57f3f4:	e5913000 	ldr	r3, [r1]
  57f3f8:	e1a00001 	mov	r0, r1
  57f3fc:	e1a04001 	mov	r4, r1
  57f400:	e1a0e00f 	mov	lr, pc
  57f404:	e593f094 	ldr	pc, [r3, #148]
  57f408:	eeb78a00 	fconsts	s16, #112
  57f40c:	e3a08002 	mov	r8, #2	; 0x2
  57f410:	e594104c 	ldr	r1, [r4, #76]
  57f414:	e3a09000 	mov	r9, #0	; 0x0
  57f418:	eddf7a89 	flds	s15, [pc, #548]
  57f41c:	e1c161d8 	ldrd	r6, [r1, #24]
  57f420:	e0062008 	and	r2, r6, r8
  57f424:	e0073009 	and	r3, r7, r9
  57f428:	e3500019 	cmp	r0, #25	; 0x19
  57f42c:	deb08a67 	fcpysle	s16, s15
  57f430:	e1920003 	orrs	r0, r2, r3
  57f434:	0a000034 	beq	57f50c <_ZN9Character15getThreatFactorEP11LevelObject+0x124>
  57f438:	e5953960 	ldr	r3, [r5, #2400]
  57f43c:	e1540003 	cmp	r4, r3
  57f440:	1284606c 	addne	r6, r4, #108	; 0x6c
  57f444:	0a000067 	beq	57f5e8 <_ZN9Character15getThreatFactorEP11LevelObject+0x200>
  57f448:	e5943884 	ldr	r3, [r4, #2180]
  57f44c:	e3530000 	cmp	r3, #0	; 0x0
  57f450:	0a000007 	beq	57f474 <_ZN9Character15getThreatFactorEP11LevelObject+0x8c>
  57f454:	e30038b8 	movw	r3, #2232	; 0x8b8
  57f458:	e3a00c01 	mov	r0, #256	; 0x100
  57f45c:	e3a01000 	mov	r1, #0	; 0x0
  57f460:	e18480d3 	ldrd	r8, [r4, r3]
  57f464:	e0082000 	and	r2, r8, r0
  57f468:	e0093001 	and	r3, r9, r1
  57f46c:	e3520c01 	cmp	r2, #256	; 0x100
  57f470:	0a000046 	beq	57f590 <_ZN9Character15getThreatFactorEP11LevelObject+0x1a8>
  57f474:	e1a00004 	mov	r0, r4
  57f478:	ebffae21 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57f47c:	e3500000 	cmp	r0, #0	; 0x0
  57f480:	1a000032 	bne	57f550 <_ZN9Character15getThreatFactorEP11LevelObject+0x168>
  57f484:	e5943960 	ldr	r3, [r4, #2400]
  57f488:	e1a00006 	mov	r0, r6
  57f48c:	e3e01000 	mvn	r1, #0	; 0x0
  57f490:	e1550003 	cmp	r5, r3
  57f494:	0ddf7a6b 	fldseq	s15, [pc, #428]
  57f498:	0e288a27 	fmulseq	s16, s16, s15
  57f49c:	ebfd37b7 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57f4a0:	e3500000 	cmp	r0, #0	; 0x0
  57f4a4:	0a000023 	beq	57f538 <_ZN9Character15getThreatFactorEP11LevelObject+0x150>
  57f4a8:	eddf7a67 	flds	s15, [pc, #412]
  57f4ac:	ee288a27 	fmuls	s16, s16, s15
  57f4b0:	e1a00004 	mov	r0, r4
  57f4b4:	ebffd17e 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  57f4b8:	e59428d0 	ldr	r2, [r4, #2256]
  57f4bc:	e59f3190 	ldr	r3, [pc, #400]	; 57f654 <_ZN9Character15getThreatFactorEP11LevelObject+0x26c>
  57f4c0:	e79f6003 	ldr	r6, [pc, r3]
  57f4c4:	e3500000 	cmp	r0, #0	; 0x0
  57f4c8:	1ddf7a5d 	fldsne	s15, [pc, #372]
  57f4cc:	e5960000 	ldr	r0, [r6]
  57f4d0:	1e288a27 	fmulsne	s16, s16, s15
  57f4d4:	e3520001 	cmp	r2, #1	; 0x1
  57f4d8:	0ddf7a59 	fldseq	s15, [pc, #356]
  57f4dc:	1ef77a08 	fconstsne	s15, #120
  57f4e0:	e3500000 	cmp	r0, #0	; 0x0
  57f4e4:	ee288a27 	fmuls	s16, s16, s15
  57f4e8:	0a000030 	beq	57f5b0 <_ZN9Character15getThreatFactorEP11LevelObject+0x1c8>
  57f4ec:	e59518d0 	ldr	r1, [r5, #2256]
  57f4f0:	ebfc2b25 	bl	48a18c <_ZN15FactionsManager18getReputationLevelEii>
  57f4f4:	ee070a10 	fmsr	s14, r0
  57f4f8:	eef87ac7 	fsitos	s15, s14
  57f4fc:	ee388a67 	fsubs	s16, s16, s15
  57f500:	ee180a10 	fmrs	r0, s16
  57f504:	ecbd8b02 	vldmia	sp!, {d8}
  57f508:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57f50c:	e3a04008 	mov	r4, #8	; 0x8
  57f510:	e3a05000 	mov	r5, #0	; 0x0
  57f514:	e0062004 	and	r2, r6, r4
  57f518:	e0073005 	and	r3, r7, r5
  57f51c:	e1920003 	orrs	r0, r2, r3
  57f520:	1a000002 	bne	57f530 <_ZN9Character15getThreatFactorEP11LevelObject+0x148>
  57f524:	e5d13020 	ldrb	r3, [r1, #32]
  57f528:	e3530000 	cmp	r3, #0	; 0x0
  57f52c:	0afffff3 	beq	57f500 <_ZN9Character15getThreatFactorEP11LevelObject+0x118>
  57f530:	ed9f8a43 	flds	s16, [pc, #268]
  57f534:	eafffff1 	b	57f500 <_ZN9Character15getThreatFactorEP11LevelObject+0x118>
  57f538:	e1a00006 	mov	r0, r6
  57f53c:	e3a01041 	mov	r1, #65	; 0x41
  57f540:	ebfd378e 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57f544:	e3500000 	cmp	r0, #0	; 0x0
  57f548:	0affffd8 	beq	57f4b0 <_ZN9Character15getThreatFactorEP11LevelObject+0xc8>
  57f54c:	eaffffd5 	b	57f4a8 <_ZN9Character15getThreatFactorEP11LevelObject+0xc0>
  57f550:	e5952050 	ldr	r2, [r5, #80]
  57f554:	ee388a08 	fadds	s16, s16, s16
  57f558:	e59f30f8 	ldr	r3, [pc, #248]	; 57f658 <_ZN9Character15getThreatFactorEP11LevelObject+0x270>
  57f55c:	e79f3003 	ldr	r3, [pc, r3]
  57f560:	e1a01302 	lsl	r1, r2, #6
  57f564:	e5933010 	ldr	r3, [r3, #16]
  57f568:	e0412182 	sub	r2, r1, r2, lsl #3
  57f56c:	e0833002 	add	r3, r3, r2
  57f570:	e5932028 	ldr	r2, [r3, #40]
  57f574:	e5933024 	ldr	r3, [r3, #36]
  57f578:	e1530002 	cmp	r3, r2
  57f57c:	0affffc0 	beq	57f484 <_ZN9Character15getThreatFactorEP11LevelObject+0x9c>
  57f580:	e5933000 	ldr	r3, [r3]
  57f584:	e3530000 	cmp	r3, #0	; 0x0
  57f588:	ae388a08 	faddsge	s16, s16, s16
  57f58c:	eaffffbc 	b	57f484 <_ZN9Character15getThreatFactorEP11LevelObject+0x9c>
  57f590:	e3530000 	cmp	r3, #0	; 0x0
  57f594:	e1a00004 	mov	r0, r4
  57f598:	0ef67a00 	fconstseq	s15, #96
  57f59c:	0e288a27 	fmulseq	s16, s16, s15
  57f5a0:	ebffadd7 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57f5a4:	e3500000 	cmp	r0, #0	; 0x0
  57f5a8:	0affffb5 	beq	57f484 <_ZN9Character15getThreatFactorEP11LevelObject+0x9c>
  57f5ac:	eaffffe7 	b	57f550 <_ZN9Character15getThreatFactorEP11LevelObject+0x168>
  57f5b0:	e59f10a4 	ldr	r1, [pc, #164]	; 57f65c <_ZN9Character15getThreatFactorEP11LevelObject+0x274>
  57f5b4:	e3a00001 	mov	r0, #1	; 0x1
  57f5b8:	e3a02036 	mov	r2, #54	; 0x36
  57f5bc:	e1a03000 	mov	r3, r0
  57f5c0:	e08f1001 	add	r1, pc, r1
  57f5c4:	ebf83338 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57f5c8:	e1a07000 	mov	r7, r0
  57f5cc:	ebfc29d5 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  57f5d0:	e1a00007 	mov	r0, r7
  57f5d4:	e5867000 	str	r7, [r6]
  57f5d8:	ebfc29d5 	bl	489d34 <_ZN15FactionsManager4initEv>
  57f5dc:	e59428d0 	ldr	r2, [r4, #2256]
  57f5e0:	e5960000 	ldr	r0, [r6]
  57f5e4:	eaffffc0 	b	57f4ec <_ZN9Character15getThreatFactorEP11LevelObject+0x104>
  57f5e8:	e284606c 	add	r6, r4, #108	; 0x6c
  57f5ec:	e3e01000 	mvn	r1, #0	; 0x0
  57f5f0:	e1a00006 	mov	r0, r6
  57f5f4:	ebfd3761 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57f5f8:	e3500000 	cmp	r0, #0	; 0x0
  57f5fc:	1affff91 	bne	57f448 <_ZN9Character15getThreatFactorEP11LevelObject+0x60>
  57f600:	e1a00006 	mov	r0, r6
  57f604:	e3a01041 	mov	r1, #65	; 0x41
  57f608:	ebfd375c 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57f60c:	e3500000 	cmp	r0, #0	; 0x0
  57f610:	1affff8c 	bne	57f448 <_ZN9Character15getThreatFactorEP11LevelObject+0x60>
  57f614:	e1a00004 	mov	r0, r4
  57f618:	ebffd125 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  57f61c:	e3500000 	cmp	r0, #0	; 0x0
  57f620:	1affff88 	bne	57f448 <_ZN9Character15getThreatFactorEP11LevelObject+0x60>
  57f624:	e59f3034 	ldr	r3, [pc, #52]	; 57f660 <_ZN9Character15getThreatFactorEP11LevelObject+0x278>
  57f628:	eddf7a08 	flds	s15, [pc, #32]
  57f62c:	e79f3003 	ldr	r3, [pc, r3]
  57f630:	ed937a00 	flds	s14, [r3]
  57f634:	eeb87ac7 	fsitos	s14, s14
  57f638:	ee677a27 	fmuls	s15, s14, s15
  57f63c:	ee288a27 	fmuls	s16, s16, s15
  57f640:	eaffff80 	b	57f448 <_ZN9Character15getThreatFactorEP11LevelObject+0x60>
  57f644:	00000000 	.word	0x00000000
  57f648:	3fe66666 	.word	0x3fe66666
  57f64c:	3dcccccc 	.word	0x3dcccccc
  57f650:	3c23d70a 	.word	0x3c23d70a
  57f654:	00908ec8 	.word	0x00908ec8
  57f658:	00909548 	.word	0x00909548
  57f65c:	007aa948 	.word	0x007aa948
  57f660:	00907774 	.word	0x00907774
