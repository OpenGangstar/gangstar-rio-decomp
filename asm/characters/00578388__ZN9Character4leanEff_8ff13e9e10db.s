/* _ZN9Character4leanEff
 * Character::lean(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32053
 * Address: 0x00578388  Size: 0x234
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32053
 * Status: analysis listing
 */

00578388 <_ZN9Character4leanEff>:
  578388:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57838c:	e24dd020 	sub	sp, sp, #32	; 0x20
  578390:	e1a05000 	mov	r5, r0
  578394:	e58d101c 	str	r1, [sp, #28]
  578398:	e58d2018 	str	r2, [sp, #24]
  57839c:	ebffca52 	bl	56acec <_ZNK9Character8isPlayerEv>
  5783a0:	e3500000 	cmp	r0, #0	; 0x0
  5783a4:	1a00004d 	bne	5784e0 <_ZN9Character4leanEff+0x158>
  5783a8:	e5953884 	ldr	r3, [r5, #2180]
  5783ac:	e3530000 	cmp	r3, #0	; 0x0
  5783b0:	0a000005 	beq	5783cc <_ZN9Character4leanEff+0x44>
  5783b4:	e285406c 	add	r4, r5, #108	; 0x6c
  5783b8:	e3a010b2 	mov	r1, #178	; 0xb2
  5783bc:	e1a00004 	mov	r0, r4
  5783c0:	ebfd53ee 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5783c4:	e3500000 	cmp	r0, #0	; 0x0
  5783c8:	0a000001 	beq	5783d4 <_ZN9Character4leanEff+0x4c>
  5783cc:	e28dd020 	add	sp, sp, #32	; 0x20
  5783d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5783d4:	e1a00004 	mov	r0, r4
  5783d8:	e3a010cd 	mov	r1, #205	; 0xcd
  5783dc:	ebfd53e7 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5783e0:	e3500000 	cmp	r0, #0	; 0x0
  5783e4:	1afffff8 	bne	5783cc <_ZN9Character4leanEff+0x44>
  5783e8:	e1a00004 	mov	r0, r4
  5783ec:	e3a010cc 	mov	r1, #204	; 0xcc
  5783f0:	ebfd53e2 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5783f4:	e3500000 	cmp	r0, #0	; 0x0
  5783f8:	1afffff3 	bne	5783cc <_ZN9Character4leanEff+0x44>
  5783fc:	e5958960 	ldr	r8, [r5, #2400]
  578400:	e3580000 	cmp	r8, #0	; 0x0
  578404:	1afffff0 	bne	5783cc <_ZN9Character4leanEff+0x44>
  578408:	e5953884 	ldr	r3, [r5, #2180]
  57840c:	e59f219c 	ldr	r2, [pc, #412]	; 5785b0 <_ZN9Character4leanEff+0x228>
  578410:	e5933050 	ldr	r3, [r3, #80]
  578414:	e79f2002 	ldr	r2, [pc, r2]
  578418:	e5921010 	ldr	r1, [r2, #16]
  57841c:	e1a02303 	lsl	r2, r3, #6
  578420:	e0422183 	sub	r2, r2, r3, lsl #3
  578424:	e0812002 	add	r2, r1, r2
  578428:	e5922010 	ldr	r2, [r2, #16]
  57842c:	e3520005 	cmp	r2, #5	; 0x5
  578430:	0a00003c 	beq	578528 <_ZN9Character4leanEff+0x1a0>
  578434:	e3530005 	cmp	r3, #5	; 0x5
  578438:	0a00003a 	beq	578528 <_ZN9Character4leanEff+0x1a0>
  57843c:	e3520006 	cmp	r2, #6	; 0x6
  578440:	0a000038 	beq	578528 <_ZN9Character4leanEff+0x1a0>
  578444:	e2854070 	add	r4, r5, #112	; 0x70
  578448:	ebfcad83 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57844c:	e1a01004 	mov	r1, r4
  578450:	e3a020b1 	mov	r2, #177	; 0xb1
  578454:	eb01ba88 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  578458:	e1a07000 	mov	r7, r0
  57845c:	ebfcad7e 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578460:	e1a01004 	mov	r1, r4
  578464:	e3a020d1 	mov	r2, #209	; 0xd1
  578468:	eb01ba83 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  57846c:	e1a06000 	mov	r6, r0
  578470:	ebfcad79 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578474:	e1a01004 	mov	r1, r4
  578478:	e3a020d2 	mov	r2, #210	; 0xd2
  57847c:	eb01ba7e 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  578480:	e1a04008 	mov	r4, r8
  578484:	e1a0c008 	mov	ip, r8
  578488:	eddf7a47 	flds	s15, [pc, #284]
  57848c:	edcd7a06 	fsts	s15, [sp, #24]
  578490:	e1a03000 	mov	r3, r0
  578494:	e3760001 	cmn	r6, #1	; 0x1
  578498:	13770001 	cmnne	r7, #1	; 0x1
  57849c:	0affffca 	beq	5783cc <_ZN9Character4leanEff+0x44>
  5784a0:	e3740001 	cmn	r4, #1	; 0x1
  5784a4:	13730001 	cmnne	r3, #1	; 0x1
  5784a8:	0affffc7 	beq	5783cc <_ZN9Character4leanEff+0x44>
  5784ac:	e37c0001 	cmn	ip, #1	; 0x1
  5784b0:	0affffc5 	beq	5783cc <_ZN9Character4leanEff+0x44>
  5784b4:	e595044c 	ldr	r0, [r5, #1100]
  5784b8:	e1a01007 	mov	r1, r7
  5784bc:	e1a02006 	mov	r2, r6
  5784c0:	eddd7a07 	flds	s15, [sp, #28]
  5784c4:	e58d4000 	str	r4, [sp]
  5784c8:	edcd7a02 	fsts	s15, [sp, #8]
  5784cc:	e58dc004 	str	ip, [sp, #4]
  5784d0:	eddd7a06 	flds	s15, [sp, #24]
  5784d4:	edcd7a03 	fsts	s15, [sp, #12]
  5784d8:	ebfd51b4 	bl	4ccbb0 <_ZN12AnimatorTree16setBlend2WeightsEiiiiiff>
  5784dc:	eaffffba 	b	5783cc <_ZN9Character4leanEff+0x44>
  5784e0:	e59f60cc 	ldr	r6, [pc, #204]	; 5785b4 <_ZN9Character4leanEff+0x22c>
  5784e4:	e3002000 	movw	r2, #0	; 0x0
  5784e8:	e59f40c8 	ldr	r4, [pc, #200]	; 5785b8 <_ZN9Character4leanEff+0x230>
  5784ec:	e28d001c 	add	r0, sp, #28	; 0x1c
  5784f0:	e08f6006 	add	r6, pc, r6
  5784f4:	e3442020 	movt	r2, #16416	; 0x4020
  5784f8:	e08f4004 	add	r4, pc, r4
  5784fc:	e5961000 	ldr	r1, [r6]
  578500:	ebffff88 	bl	578328 <_Z6smoothRfff>
  578504:	eddd7a07 	flds	s15, [sp, #28]
  578508:	e28d0018 	add	r0, sp, #24	; 0x18
  57850c:	edc67a00 	fsts	s15, [r6]
  578510:	e5941000 	ldr	r1, [r4]
  578514:	e3a02101 	mov	r2, #1073741824	; 0x40000000
  578518:	ebffff82 	bl	578328 <_Z6smoothRfff>
  57851c:	eddd7a06 	flds	s15, [sp, #24]
  578520:	edc47a00 	fsts	s15, [r4]
  578524:	eaffff9f 	b	5783a8 <_ZN9Character4leanEff+0x20>
  578528:	e2858070 	add	r8, r5, #112	; 0x70
  57852c:	ebfcad4a 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578530:	e3a020c2 	mov	r2, #194	; 0xc2
  578534:	e1a01008 	mov	r1, r8
  578538:	eb01ba4f 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  57853c:	e1a07000 	mov	r7, r0
  578540:	ebfcad45 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578544:	e1a01008 	mov	r1, r8
  578548:	e3a020d1 	mov	r2, #209	; 0xd1
  57854c:	eb01ba4a 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  578550:	e1a06000 	mov	r6, r0
  578554:	ebfcad40 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578558:	e1a01008 	mov	r1, r8
  57855c:	e3a020d2 	mov	r2, #210	; 0xd2
  578560:	eb01ba45 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  578564:	e58d0014 	str	r0, [sp, #20]
  578568:	ebfcad3b 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57856c:	e1a01008 	mov	r1, r8
  578570:	e3a020c0 	mov	r2, #192	; 0xc0
  578574:	eb01ba40 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  578578:	e1a04000 	mov	r4, r0
  57857c:	ebfcad36 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578580:	e3a020c1 	mov	r2, #193	; 0xc1
  578584:	e1a01008 	mov	r1, r8
  578588:	eb01ba3b 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  57858c:	e5952884 	ldr	r2, [r5, #2180]
  578590:	e59d3014 	ldr	r3, [sp, #20]
  578594:	e5922050 	ldr	r2, [r2, #80]
  578598:	e3520005 	cmp	r2, #5	; 0x5
  57859c:	0ddf7a02 	fldseq	s15, [pc, #8]
  5785a0:	e1a0c000 	mov	ip, r0
  5785a4:	0dcd7a06 	fstseq	s15, [sp, #24]
  5785a8:	eaffffb9 	b	578494 <_ZN9Character4leanEff+0x10c>
  5785ac:	00000000 	.word	0x00000000
  5785b0:	00910690 	.word	0x00910690
  5785b4:	00ab8054 	.word	0x00ab8054
  5785b8:	00ab8050 	.word	0x00ab8050
