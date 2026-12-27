/* _ZN7Vehicle13LightNodeInfo13UpdateVisibleEif
 * Vehicle::LightNodeInfo::UpdateVisible(int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8451
 * Address: 0x0061c3b8  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 8451
 * Status: analysis listing
 */

0061c3b8 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif>:
  61c3b8:	eeb77a00 	fconsts	s14, #112
  61c3bc:	ee072a90 	fmsr	s15, r2
  61c3c0:	e59f317c 	ldr	r3, [pc, #380]	; 61c544 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x18c>
  61c3c4:	e92d4070 	push	{r4, r5, r6, lr}
  61c3c8:	e79f3003 	ldr	r3, [pc, r3]
  61c3cc:	e1a04000 	mov	r4, r0
  61c3d0:	ee377a67 	fsubs	s14, s14, s15
  61c3d4:	eef27a04 	fconsts	s15, #36
  61c3d8:	ee677a27 	fmuls	s15, s14, s15
  61c3dc:	eefd7ae7 	ftosizs	s15, s15
  61c3e0:	ee172a90 	fmrs	r2, s15
  61c3e4:	e793c202 	ldr	ip, [r3, r2, lsl #4]
  61c3e8:	e35c0000 	cmp	ip, #0	; 0x0
  61c3ec:	0a000026 	beq	61c48c <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xd4>
  61c3f0:	e1a0c082 	lsl	ip, r2, #1
  61c3f4:	e28cc001 	add	ip, ip, #1	; 0x1
  61c3f8:	e793518c 	ldr	r5, [r3, ip, lsl #3]
  61c3fc:	e3550000 	cmp	r5, #0	; 0x0
  61c400:	0a000037 	beq	61c4e4 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x12c>
  61c404:	e5900024 	ldr	r0, [r0, #36]
  61c408:	e0611000 	rsb	r1, r1, r0
  61c40c:	e5841024 	str	r1, [r4, #36]
  61c410:	e3510000 	cmp	r1, #0	; 0x0
  61c414:	a5d43021 	ldrbge	r3, [r4, #33]
  61c418:	ba00001f 	blt	61c49c <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xe4>
  61c41c:	e3530000 	cmp	r3, #0	; 0x0
  61c420:	13a05001 	movne	r5, #1	; 0x1
  61c424:	0a000009 	beq	61c450 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x98>
  61c428:	e5943028 	ldr	r3, [r4, #40]
  61c42c:	e3730001 	cmn	r3, #1	; 0x1
  61c430:	0a000031 	beq	61c4fc <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x144>
  61c434:	e3530000 	cmp	r3, #0	; 0x0
  61c438:	1a00000e 	bne	61c478 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xc0>
  61c43c:	e1a00004 	mov	r0, r4
  61c440:	e1a02005 	mov	r2, r5
  61c444:	e3a01001 	mov	r1, #1	; 0x1
  61c448:	e8bd4070 	pop	{r4, r5, r6, lr}
  61c44c:	eafff5aa 	b	619afc <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  61c450:	e5d43020 	ldrb	r3, [r4, #32]
  61c454:	e3530000 	cmp	r3, #0	; 0x0
  61c458:	0a000004 	beq	61c470 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0xb8>
  61c45c:	e5942024 	ldr	r2, [r4, #36]
  61c460:	e594302c 	ldr	r3, [r4, #44]
  61c464:	e1a03352 	asr	r3, r2, r3
  61c468:	e3130001 	tst	r3, #1	; 0x1
  61c46c:	1a000028 	bne	61c514 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x15c>
  61c470:	e3a05000 	mov	r5, #0	; 0x0
  61c474:	eaffffeb 	b	61c428 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x70>
  61c478:	e1a00004 	mov	r0, r4
  61c47c:	e1a01005 	mov	r1, r5
  61c480:	e3a02001 	mov	r2, #1	; 0x1
  61c484:	e8bd4070 	pop	{r4, r5, r6, lr}
  61c488:	eafff59b 	b	619afc <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  61c48c:	e1a0100c 	mov	r1, ip
  61c490:	e1a0200c 	mov	r2, ip
  61c494:	e8bd4070 	pop	{r4, r5, r6, lr}
  61c498:	eafff597 	b	619afc <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  61c49c:	e5d41021 	ldrb	r1, [r4, #33]
  61c4a0:	e3510000 	cmp	r1, #0	; 0x0
  61c4a4:	1083318c 	addne	r3, r3, ip, lsl #3
  61c4a8:	00833202 	addeq	r3, r3, r2, lsl #4
  61c4ac:	15d42020 	ldrbne	r2, [r4, #32]
  61c4b0:	15933004 	ldrne	r3, [r3, #4]
  61c4b4:	05933004 	ldreq	r3, [r3, #4]
  61c4b8:	12222001 	eorne	r2, r2, #1	; 0x1
  61c4bc:	15c42020 	strbne	r2, [r4, #32]
  61c4c0:	e3530000 	cmp	r3, #0	; 0x0
  61c4c4:	e5843024 	str	r3, [r4, #36]
  61c4c8:	c2213001 	eorgt	r3, r1, #1	; 0x1
  61c4cc:	d1a03001 	movle	r3, r1
  61c4d0:	c5c43021 	strbgt	r3, [r4, #33]
  61c4d4:	e3530000 	cmp	r3, #0	; 0x0
  61c4d8:	13a05001 	movne	r5, #1	; 0x1
  61c4dc:	1affffd1 	bne	61c428 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x70>
  61c4e0:	eaffffda 	b	61c450 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x98>
  61c4e4:	e3a01001 	mov	r1, #1	; 0x1
  61c4e8:	e1a02001 	mov	r2, r1
  61c4ec:	ebfff582 	bl	619afc <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  61c4f0:	e3e03000 	mvn	r3, #0	; 0x0
  61c4f4:	e5843028 	str	r3, [r4, #40]
  61c4f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  61c4fc:	ebf553f9 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  61c500:	e0803fa0 	add	r3, r0, r0, lsr #31
  61c504:	e2033001 	and	r3, r3, #1	; 0x1
  61c508:	e0433fa0 	sub	r3, r3, r0, lsr #31
  61c50c:	e5843028 	str	r3, [r4, #40]
  61c510:	eaffffc7 	b	61c434 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x7c>
  61c514:	ebf553f3 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  61c518:	e3063667 	movw	r3, #26215	; 0x6667
  61c51c:	e3463666 	movt	r3, #26214	; 0x6666
  61c520:	e3a05001 	mov	r5, #1	; 0x1
  61c524:	e0c31093 	smull	r1, r3, r3, r0
  61c528:	e1a02fc0 	asr	r2, r0, #31
  61c52c:	e0623553 	rsb	r3, r2, r3, asr r5
  61c530:	e0833103 	add	r3, r3, r3, lsl #2
  61c534:	e0630000 	rsb	r0, r3, r0
  61c538:	e2800004 	add	r0, r0, #4	; 0x4
  61c53c:	e584002c 	str	r0, [r4, #44]
  61c540:	eaffffb8 	b	61c428 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif+0x70>
  61c544:	0086d66c 	.word	0x0086d66c
