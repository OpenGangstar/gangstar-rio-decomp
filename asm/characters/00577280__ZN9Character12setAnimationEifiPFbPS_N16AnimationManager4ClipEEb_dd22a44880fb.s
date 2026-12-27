/* _ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb
 * Character::setAnimation(int, float, int, bool (*)(Character*, AnimationManager::Clip), bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5597
 * Address: 0x00577280  Size: 0x40c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5597
 * Status: analysis listing
 */

00577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>:
  577280:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  577284:	e24dd014 	sub	sp, sp, #20	; 0x14
  577288:	e1a09003 	mov	r9, r3
  57728c:	e59f53dc 	ldr	r5, [pc, #988]	; 577670 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3f0>
  577290:	e58d2008 	str	r2, [sp, #8]
  577294:	e1a04000 	mov	r4, r0
  577298:	e5902aa0 	ldr	r2, [r0, #2720]
  57729c:	e08f5005 	add	r5, pc, r5
  5772a0:	e59d3038 	ldr	r3, [sp, #56]
  5772a4:	e1a06001 	mov	r6, r1
  5772a8:	e3720001 	cmn	r2, #1	; 0x1
  5772ac:	e5ddb03c 	ldrb	fp, [sp, #60]
  5772b0:	e58d300c 	str	r3, [sp, #12]
  5772b4:	0a000000 	beq	5772bc <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3c>
  5772b8:	eb003356 	bl	584018 <_ZN9Character21removeRandomAnimationEv>
  5772bc:	e59f83b0 	ldr	r8, [pc, #944]	; 577674 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3f4>
  5772c0:	e584646c 	str	r6, [r4, #1132]
  5772c4:	e7957008 	ldr	r7, [r5, r8]
  5772c8:	e5970000 	ldr	r0, [r7]
  5772cc:	e3500000 	cmp	r0, #0	; 0x0
  5772d0:	0a0000ad 	beq	57758c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x30c>
  5772d4:	e284a070 	add	sl, r4, #112	; 0x70
  5772d8:	e1a02006 	mov	r2, r6
  5772dc:	e1a0100a 	mov	r1, sl
  5772e0:	eb01bedb 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5772e4:	e7957008 	ldr	r7, [r5, r8]
  5772e8:	e5840460 	str	r0, [r4, #1120]
  5772ec:	e5973000 	ldr	r3, [r7]
  5772f0:	e3530000 	cmp	r3, #0	; 0x0
  5772f4:	0a0000b1 	beq	5775c0 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x340>
  5772f8:	eb01bbaf 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5772fc:	e5d43731 	ldrb	r3, [r4, #1841]
  577300:	e3530000 	cmp	r3, #0	; 0x0
  577304:	e1a07000 	mov	r7, r0
  577308:	1a000004 	bne	577320 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xa0>
  57730c:	e59f3364 	ldr	r3, [pc, #868]	; 577678 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3f8>
  577310:	e7953003 	ldr	r3, [r5, r3]
  577314:	e5d33000 	ldrb	r3, [r3]
  577318:	e3530000 	cmp	r3, #0	; 0x0
  57731c:	1a000082 	bne	57752c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x2ac>
  577320:	e5943494 	ldr	r3, [r4, #1172]
  577324:	e1530006 	cmp	r3, r6
  577328:	0a000001 	beq	577334 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xb4>
  57732c:	e1a00004 	mov	r0, r4
  577330:	ebffb1ae 	bl	5639f0 <_ZN9Character19onAnimationInteruptEPS_>
  577334:	e1a00004 	mov	r0, r4
  577338:	ebffbcfa 	bl	566728 <_ZNK9Character36hasUninterruptibleMonitoredAnimationEv>
  57733c:	e3500000 	cmp	r0, #0	; 0x0
  577340:	0a000020 	beq	5773c8 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x148>
  577344:	e35b0000 	cmp	fp, #0	; 0x0
  577348:	0a000047 	beq	57746c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1ec>
  57734c:	e5d43521 	ldrb	r3, [r4, #1313]
  577350:	e2845e45 	add	r5, r4, #1104	; 0x450
  577354:	e2855004 	add	r5, r5, #4	; 0x4
  577358:	e1a00004 	mov	r0, r4
  57735c:	e3530000 	cmp	r3, #0	; 0x0
  577360:	e1a01005 	mov	r1, r5
  577364:	13a0307d 	movne	r3, #125	; 0x7d
  577368:	1584348c 	strne	r3, [r4, #1164]
  57736c:	13a03000 	movne	r3, #0	; 0x0
  577370:	15c43521 	strbne	r3, [r4, #1313]
  577374:	e5972004 	ldr	r2, [r7, #4]
  577378:	e3a03000 	mov	r3, #0	; 0x0
  57737c:	e59dc008 	ldr	ip, [sp, #8]
  577380:	e584245c 	str	r2, [r4, #1116]
  577384:	e584c468 	str	ip, [r4, #1128]
  577388:	e5d7200c 	ldrb	r2, [r7, #12]
  57738c:	e5c42454 	strb	r2, [r4, #1108]
  577390:	e5972010 	ldr	r2, [r7, #16]
  577394:	e5c43456 	strb	r3, [r4, #1110]
  577398:	e59dc00c 	ldr	ip, [sp, #12]
  57739c:	e5842458 	str	r2, [r4, #1112]
  5773a0:	e5c43455 	strb	r3, [r4, #1109]
  5773a4:	e584c470 	str	ip, [r4, #1136]
  5773a8:	e5849464 	str	r9, [r4, #1124]
  5773ac:	ebffb159 	bl	563918 <_ZN9Character16onAnimationStartEPS_PN16AnimationManager4ClipE>
  5773b0:	e284006c 	add	r0, r4, #108	; 0x6c
  5773b4:	e1a01005 	mov	r1, r5
  5773b8:	e1a02009 	mov	r2, r9
  5773bc:	e28dd014 	add	sp, sp, #20	; 0x14
  5773c0:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5773c4:	eafd5843 	b	4cd4d8 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi>
  5773c8:	e1a00004 	mov	r0, r4
  5773cc:	e5941494 	ldr	r1, [r4, #1172]
  5773d0:	ebffbcc6 	bl	5666f0 <_ZNK9Character20isMonitoredAnimationEi>
  5773d4:	e3500000 	cmp	r0, #0	; 0x0
  5773d8:	0affffd9 	beq	577344 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xc4>
  5773dc:	e7955008 	ldr	r5, [r5, r8]
  5773e0:	e5950000 	ldr	r0, [r5]
  5773e4:	e3500000 	cmp	r0, #0	; 0x0
  5773e8:	0a000089 	beq	577614 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x394>
  5773ec:	e1a0100a 	mov	r1, sl
  5773f0:	e5942764 	ldr	r2, [r4, #1892]
  5773f4:	eb01be96 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5773f8:	e1a05000 	mov	r5, r0
  5773fc:	e5940460 	ldr	r0, [r4, #1120]
  577400:	eb01ba24 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  577404:	e3500000 	cmp	r0, #0	; 0x0
  577408:	1a00005c 	bne	577580 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x300>
  57740c:	e5940460 	ldr	r0, [r4, #1120]
  577410:	eb01ba35 	bl	5e5cec <_ZN16AnimationManager15isMainAnimationEi>
  577414:	e3500000 	cmp	r0, #0	; 0x0
  577418:	1a000054 	bne	577570 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x2f0>
  57741c:	e35b0000 	cmp	fp, #0	; 0x0
  577420:	1affffc9 	bne	57734c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xcc>
  577424:	ebf865fd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  577428:	ebff7d37 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  57742c:	e3500000 	cmp	r0, #0	; 0x0
  577430:	1affffc5 	bne	57734c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xcc>
  577434:	e5940460 	ldr	r0, [r4, #1120]
  577438:	eb01ba21 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  57743c:	e3500000 	cmp	r0, #0	; 0x0
  577440:	0a00003c 	beq	577538 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x2b8>
  577444:	e5d434a6 	ldrb	r3, [r4, #1190]
  577448:	e3530000 	cmp	r3, #0	; 0x0
  57744c:	1a000039 	bne	577538 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x2b8>
  577450:	e5940488 	ldr	r0, [r4, #1160]
  577454:	eb01ba0f 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  577458:	e3500000 	cmp	r0, #0	; 0x0
  57745c:	0a000065 	beq	5775f8 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x378>
  577460:	e3a00000 	mov	r0, #0	; 0x0
  577464:	e28dd014 	add	sp, sp, #20	; 0x14
  577468:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57746c:	ebf865eb 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  577470:	ebff7d25 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  577474:	e3500000 	cmp	r0, #0	; 0x0
  577478:	1affffe9 	bne	577424 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1a4>
  57747c:	e1a00004 	mov	r0, r4
  577480:	ebffbca8 	bl	566728 <_ZNK9Character36hasUninterruptibleMonitoredAnimationEv>
  577484:	e3500000 	cmp	r0, #0	; 0x0
  577488:	0affffe5 	beq	577424 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1a4>
  57748c:	e1a01006 	mov	r1, r6
  577490:	e1a00004 	mov	r0, r4
  577494:	ebffbc95 	bl	5666f0 <_ZNK9Character20isMonitoredAnimationEi>
  577498:	e3500000 	cmp	r0, #0	; 0x0
  57749c:	1affffe0 	bne	577424 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1a4>
  5774a0:	e7955008 	ldr	r5, [r5, r8]
  5774a4:	e5950000 	ldr	r0, [r5]
  5774a8:	e3500000 	cmp	r0, #0	; 0x0
  5774ac:	1a00000b 	bne	5774e0 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x260>
  5774b0:	e59f11c4 	ldr	r1, [pc, #452]	; 57767c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3fc>
  5774b4:	e3a020c0 	mov	r2, #192	; 0xc0
  5774b8:	e3a03001 	mov	r3, #1	; 0x1
  5774bc:	e3a0004c 	mov	r0, #76	; 0x4c
  5774c0:	e08f1001 	add	r1, pc, r1
  5774c4:	ebf85378 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5774c8:	e1a06000 	mov	r6, r0
  5774cc:	eb01b8f9 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5774d0:	e1a00006 	mov	r0, r6
  5774d4:	e5856000 	str	r6, [r5]
  5774d8:	eb01b947 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5774dc:	e5950000 	ldr	r0, [r5]
  5774e0:	e1a0100a 	mov	r1, sl
  5774e4:	e5942764 	ldr	r2, [r4, #1892]
  5774e8:	eb01be59 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5774ec:	e1a05000 	mov	r5, r0
  5774f0:	e5940460 	ldr	r0, [r4, #1120]
  5774f4:	eb01b9e7 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  5774f8:	e3500000 	cmp	r0, #0	; 0x0
  5774fc:	1affffd7 	bne	577460 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1e0>
  577500:	e5940460 	ldr	r0, [r4, #1120]
  577504:	eb01b9f8 	bl	5e5cec <_ZN16AnimationManager15isMainAnimationEi>
  577508:	e3500000 	cmp	r0, #0	; 0x0
  57750c:	1a00004d 	bne	577648 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3c8>
  577510:	e5940460 	ldr	r0, [r4, #1120]
  577514:	eb01b9ea 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  577518:	e3500000 	cmp	r0, #0	; 0x0
  57751c:	1a00004e 	bne	57765c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x3dc>
  577520:	e1a00004 	mov	r0, r4
  577524:	ebffb159 	bl	563a90 <_ZN9Character28onMonitoredAnimationInteruptEPS_>
  577528:	eaffffbd 	b	577424 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1a4>
  57752c:	e1a00004 	mov	r0, r4
  577530:	ebffcdf3 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  577534:	eaffff79 	b	577320 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xa0>
  577538:	e5940460 	ldr	r0, [r4, #1120]
  57753c:	eb01b9ea 	bl	5e5cec <_ZN16AnimationManager15isMainAnimationEi>
  577540:	e3500000 	cmp	r0, #0	; 0x0
  577544:	0affff80 	beq	57734c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xcc>
  577548:	e5d4347e 	ldrb	r3, [r4, #1150]
  57754c:	e3530000 	cmp	r3, #0	; 0x0
  577550:	1affff7d 	bne	57734c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xcc>
  577554:	e1a0200a 	mov	r2, sl
  577558:	e5940494 	ldr	r0, [r4, #1172]
  57755c:	e5941488 	ldr	r1, [r4, #1160]
  577560:	eb01be5c 	bl	5e6ed8 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE>
  577564:	e3500000 	cmp	r0, #0	; 0x0
  577568:	0affffbc 	beq	577460 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1e0>
  57756c:	eaffff76 	b	57734c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xcc>
  577570:	e1a00005 	mov	r0, r5
  577574:	eb01b9dc 	bl	5e5cec <_ZN16AnimationManager15isMainAnimationEi>
  577578:	e3500000 	cmp	r0, #0	; 0x0
  57757c:	0affffa6 	beq	57741c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x19c>
  577580:	e1a00004 	mov	r0, r4
  577584:	ebffb141 	bl	563a90 <_ZN9Character28onMonitoredAnimationInteruptEPS_>
  577588:	eaffffa3 	b	57741c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x19c>
  57758c:	e59f10ec 	ldr	r1, [pc, #236]	; 577680 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x400>
  577590:	e3a020c0 	mov	r2, #192	; 0xc0
  577594:	e3a03001 	mov	r3, #1	; 0x1
  577598:	e3a0004c 	mov	r0, #76	; 0x4c
  57759c:	e08f1001 	add	r1, pc, r1
  5775a0:	ebf85341 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5775a4:	e1a0a000 	mov	sl, r0
  5775a8:	eb01b8c2 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5775ac:	e1a0000a 	mov	r0, sl
  5775b0:	e587a000 	str	sl, [r7]
  5775b4:	eb01b910 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5775b8:	e5970000 	ldr	r0, [r7]
  5775bc:	eaffff44 	b	5772d4 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x54>
  5775c0:	e59f10bc 	ldr	r1, [pc, #188]	; 577684 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x404>
  5775c4:	e3a020c0 	mov	r2, #192	; 0xc0
  5775c8:	e3a03001 	mov	r3, #1	; 0x1
  5775cc:	e3a0004c 	mov	r0, #76	; 0x4c
  5775d0:	e08f1001 	add	r1, pc, r1
  5775d4:	ebf85334 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5775d8:	e58d0004 	str	r0, [sp, #4]
  5775dc:	eb01b8b5 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5775e0:	e59d3004 	ldr	r3, [sp, #4]
  5775e4:	e1a00003 	mov	r0, r3
  5775e8:	e5873000 	str	r3, [r7]
  5775ec:	eb01b902 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5775f0:	e5940460 	ldr	r0, [r4, #1120]
  5775f4:	eaffff3f 	b	5772f8 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x78>
  5775f8:	e1a0200a 	mov	r2, sl
  5775fc:	e59404bc 	ldr	r0, [r4, #1212]
  577600:	e59414b0 	ldr	r1, [r4, #1200]
  577604:	eb01be33 	bl	5e6ed8 <_ZN16AnimationManager16canBeInterruptedEiiRN4Data12AnimationSetE>
  577608:	e3500000 	cmp	r0, #0	; 0x0
  57760c:	1affff4e 	bne	57734c <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0xcc>
  577610:	eaffff92 	b	577460 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1e0>
  577614:	e59f106c 	ldr	r1, [pc, #108]	; 577688 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x408>
  577618:	e3a020c0 	mov	r2, #192	; 0xc0
  57761c:	e3a03001 	mov	r3, #1	; 0x1
  577620:	e3a0004c 	mov	r0, #76	; 0x4c
  577624:	e08f1001 	add	r1, pc, r1
  577628:	ebf8531f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57762c:	e1a06000 	mov	r6, r0
  577630:	eb01b8a0 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  577634:	e1a00006 	mov	r0, r6
  577638:	e5856000 	str	r6, [r5]
  57763c:	eb01b8ee 	bl	5e59fc <_ZN16AnimationManager4initEv>
  577640:	e5950000 	ldr	r0, [r5]
  577644:	eaffff68 	b	5773ec <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x16c>
  577648:	e1a00005 	mov	r0, r5
  57764c:	eb01b9a6 	bl	5e5cec <_ZN16AnimationManager15isMainAnimationEi>
  577650:	e3500000 	cmp	r0, #0	; 0x0
  577654:	1affff81 	bne	577460 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1e0>
  577658:	eaffffac 	b	577510 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x290>
  57765c:	e1a00005 	mov	r0, r5
  577660:	eb01b997 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  577664:	e3500000 	cmp	r0, #0	; 0x0
  577668:	1affff7c 	bne	577460 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x1e0>
  57766c:	eaffffab 	b	577520 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb+0x2a0>
  577670:	0090e208 	.word	0x0090e208
  577674:	00004638 	.word	0x00004638
  577678:	00003cf0 	.word	0x00003cf0
  57767c:	007bf538 	.word	0x007bf538
  577680:	007bf45c 	.word	0x007bf45c
  577684:	007bf428 	.word	0x007bf428
  577688:	007bf3d4 	.word	0x007bf3d4
