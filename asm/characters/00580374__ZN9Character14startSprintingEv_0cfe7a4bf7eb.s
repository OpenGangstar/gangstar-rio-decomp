/* _ZN9Character14startSprintingEv
 * Character::startSprinting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10722
 * Address: 0x00580374  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10722
 * Status: analysis listing
 */

00580374 <_ZN9Character14startSprintingEv>:
  580374:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  580378:	e59f51a4 	ldr	r5, [pc, #420]	; 580524 <_ZN9Character14startSprintingEv+0x1b0>
  58037c:	e59f61a4 	ldr	r6, [pc, #420]	; 580528 <_ZN9Character14startSprintingEv+0x1b4>
  580380:	e3073abc 	movw	r3, #31420	; 0x7abc
  580384:	e08f5005 	add	r5, pc, r5
  580388:	e3403001 	movt	r3, #1	; 0x1
  58038c:	e1a04000 	mov	r4, r0
  580390:	e7952006 	ldr	r2, [r5, r6]
  580394:	e5922000 	ldr	r2, [r2]
  580398:	e7923003 	ldr	r3, [r2, r3]
  58039c:	e593301c 	ldr	r3, [r3, #28]
  5803a0:	e1a00003 	mov	r0, r3
  5803a4:	e5933000 	ldr	r3, [r3]
  5803a8:	e1a0e00f 	mov	lr, pc
  5803ac:	e593f010 	ldr	pc, [r3, #16]
  5803b0:	e59435d8 	ldr	r3, [r4, #1496]
  5803b4:	e2833f7d 	add	r3, r3, #500	; 0x1f4
  5803b8:	e1530000 	cmp	r3, r0
  5803bc:	88bd8370 	pophi	{r4, r5, r6, r8, r9, pc}
  5803c0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5803c4:	e3a01000 	mov	r1, #0	; 0x0
  5803c8:	e3a00001 	mov	r0, #1	; 0x1
  5803cc:	e18480d3 	ldrd	r8, [r4, r3]
  5803d0:	e0082000 	and	r2, r8, r0
  5803d4:	e0093001 	and	r3, r9, r1
  5803d8:	e1921003 	orrs	r1, r2, r3
  5803dc:	08bd8370 	popeq	{r4, r5, r6, r8, r9, pc}
  5803e0:	e5d4397e 	ldrb	r3, [r4, #2430]
  5803e4:	e3530000 	cmp	r3, #0	; 0x0
  5803e8:	18bd8370 	popne	{r4, r5, r6, r8, r9, pc}
  5803ec:	e5d435e8 	ldrb	r3, [r4, #1512]
  5803f0:	e3530000 	cmp	r3, #0	; 0x0
  5803f4:	18bd8370 	popne	{r4, r5, r6, r8, r9, pc}
  5803f8:	e284006c 	add	r0, r4, #108	; 0x6c
  5803fc:	e3a01077 	mov	r1, #119	; 0x77
  580400:	ebfd33de 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  580404:	e3500000 	cmp	r0, #0	; 0x0
  580408:	1a000040 	bne	580510 <_ZN9Character14startSprintingEv+0x19c>
  58040c:	e7952006 	ldr	r2, [r5, r6]
  580410:	e3073abc 	movw	r3, #31420	; 0x7abc
  580414:	e3403001 	movt	r3, #1	; 0x1
  580418:	e5922000 	ldr	r2, [r2]
  58041c:	e7923003 	ldr	r3, [r2, r3]
  580420:	e593301c 	ldr	r3, [r3, #28]
  580424:	e1a00003 	mov	r0, r3
  580428:	e5933000 	ldr	r3, [r3]
  58042c:	e1a0e00f 	mov	lr, pc
  580430:	e593f010 	ldr	pc, [r3, #16]
  580434:	e59425d8 	ldr	r2, [r4, #1496]
  580438:	ee062a10 	fmsr	s12, r2
  58043c:	eeb86a46 	fuitos	s12, s12
  580440:	e59435dc 	ldr	r3, [r4, #1500]
  580444:	ee063a90 	fmsr	s13, r3
  580448:	e2841e5e 	add	r1, r4, #1504	; 0x5e0
  58044c:	ed917a00 	flds	s14, [r1]
  580450:	e5d435e8 	ldrb	r3, [r4, #1512]
  580454:	eef86a66 	fuitos	s13, s13
  580458:	eef77a00 	fconsts	s15, #112
  58045c:	ee050a10 	fmsr	s10, r0
  580460:	eef85a45 	fuitos	s11, s10
  580464:	ee356ac6 	fsubs	s12, s11, s12
  580468:	eec66a26 	fdivs	s13, s12, s13
  58046c:	ee367a87 	fadds	s14, s13, s14
  580470:	eeb47ae7 	fcmpes	s14, s15
  580474:	ee171a10 	fmrs	r1, s14
  580478:	e58415e0 	str	r1, [r4, #1504]
  58047c:	eef1fa10 	fmstat
  580480:	ce172a90 	fmrsgt	r2, s15
  580484:	c58425e0 	strgt	r2, [r4, #1504]
  580488:	e3530000 	cmp	r3, #0	; 0x0
  58048c:	1a000018 	bne	5804f4 <_ZN9Character14startSprintingEv+0x180>
  580490:	e2841e5e 	add	r1, r4, #1504	; 0x5e0
  580494:	eddf7a21 	flds	s15, [pc, #132]
  580498:	e2811004 	add	r1, r1, #4	; 0x4
  58049c:	ed917a00 	flds	s14, [r1]
  5804a0:	ee677a27 	fmuls	s15, s14, s15
  5804a4:	e7952006 	ldr	r2, [r5, r6]
  5804a8:	e58435d8 	str	r3, [r4, #1496]
  5804ac:	e30019c4 	movw	r1, #2500	; 0x9c4
  5804b0:	e3073abc 	movw	r3, #31420	; 0x7abc
  5804b4:	e58415dc 	str	r1, [r4, #1500]
  5804b8:	e3403001 	movt	r3, #1	; 0x1
  5804bc:	eefc7ae7 	ftouizs	s15, s15
  5804c0:	ee171a90 	fmrs	r1, s15
  5804c4:	e58415d4 	str	r1, [r4, #1492]
  5804c8:	e5922000 	ldr	r2, [r2]
  5804cc:	e7923003 	ldr	r3, [r2, r3]
  5804d0:	e593301c 	ldr	r3, [r3, #28]
  5804d4:	e1a00003 	mov	r0, r3
  5804d8:	e5933000 	ldr	r3, [r3]
  5804dc:	e1a0e00f 	mov	lr, pc
  5804e0:	e593f010 	ldr	pc, [r3, #16]
  5804e4:	e3a01001 	mov	r1, #1	; 0x1
  5804e8:	e58405d0 	str	r0, [r4, #1488]
  5804ec:	e1a00004 	mov	r0, r4
  5804f0:	eb0000b6 	bl	5807d0 <_ZN9Character14setIsSprintingEb>
  5804f4:	e5943000 	ldr	r3, [r4]
  5804f8:	e1a00004 	mov	r0, r4
  5804fc:	e1a0e00f 	mov	lr, pc
  580500:	e593f158 	ldr	pc, [r3, #344]
  580504:	e3a03001 	mov	r3, #1	; 0x1
  580508:	e5c43aae 	strb	r3, [r4, #2734]
  58050c:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  580510:	e5d4347e 	ldrb	r3, [r4, #1150]
  580514:	e3530000 	cmp	r3, #0	; 0x0
  580518:	08bd8370 	popeq	{r4, r5, r6, r8, r9, pc}
  58051c:	eaffffba 	b	58040c <_ZN9Character14startSprintingEv+0x98>
  580520:	459c4000 	.word	0x459c4000
  580524:	00905120 	.word	0x00905120
  580528:	000047e0 	.word	0x000047e0
