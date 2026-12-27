/* _ZNK12SprintButton6draw2dEv
 * SprintButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24100
 * Address: 0x0043b350  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SprintButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24100
 * Status: analysis listing
 */

0043b350 <_ZNK12SprintButton6draw2dEv>:
  43b350:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43b354:	e5903024 	ldr	r3, [r0, #36]
  43b358:	e59f5134 	ldr	r5, [pc, #308]	; 43b494 <_ZNK12SprintButton6draw2dEv+0x144>
  43b35c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43b360:	e3130001 	tst	r3, #1	; 0x1
  43b364:	e1a04000 	mov	r4, r0
  43b368:	e08f5005 	add	r5, pc, r5
  43b36c:	1a000001 	bne	43b378 <_ZNK12SprintButton6draw2dEv+0x28>
  43b370:	e28dd00c 	add	sp, sp, #12	; 0xc
  43b374:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43b378:	ebffdcd4 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  43b37c:	e59f3114 	ldr	r3, [pc, #276]	; 43b498 <_ZNK12SprintButton6draw2dEv+0x148>
  43b380:	e3e06000 	mvn	r6, #0	; 0x0
  43b384:	e7953003 	ldr	r3, [r5, r3]
  43b388:	e5d33000 	ldrb	r3, [r3]
  43b38c:	e3530000 	cmp	r3, #0	; 0x0
  43b390:	e59f3104 	ldr	r3, [pc, #260]	; 43b49c <_ZNK12SprintButton6draw2dEv+0x14c>
  43b394:	17952003 	ldrne	r2, [r5, r3]
  43b398:	07957003 	ldreq	r7, [r5, r3]
  43b39c:	e3a05000 	mov	r5, #0	; 0x0
  43b3a0:	15921000 	ldrne	r1, [r2]
  43b3a4:	11a07002 	movne	r7, r2
  43b3a8:	12811e1e 	addne	r1, r1, #480	; 0x1e0
  43b3ac:	15821000 	strne	r1, [r2]
  43b3b0:	e1a02005 	mov	r2, r5
  43b3b4:	e594302c 	ldr	r3, [r4, #44]
  43b3b8:	e5836034 	str	r6, [r3, #52]
  43b3bc:	e5835028 	str	r5, [r3, #40]
  43b3c0:	e583502c 	str	r5, [r3, #44]
  43b3c4:	e5836030 	str	r6, [r3, #48]
  43b3c8:	e594002c 	ldr	r0, [r4, #44]
  43b3cc:	e5941030 	ldr	r1, [r4, #48]
  43b3d0:	e5973000 	ldr	r3, [r7]
  43b3d4:	e58d5000 	str	r5, [sp]
  43b3d8:	eb06c189 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b3dc:	e594302c 	ldr	r3, [r4, #44]
  43b3e0:	e1a02005 	mov	r2, r5
  43b3e4:	e5836034 	str	r6, [r3, #52]
  43b3e8:	e5835028 	str	r5, [r3, #40]
  43b3ec:	e583502c 	str	r5, [r3, #44]
  43b3f0:	e5836030 	str	r6, [r3, #48]
  43b3f4:	e594302c 	ldr	r3, [r4, #44]
  43b3f8:	e5941090 	ldr	r1, [r4, #144]
  43b3fc:	e5835028 	str	r5, [r3, #40]
  43b400:	e583502c 	str	r5, [r3, #44]
  43b404:	e5836030 	str	r6, [r3, #48]
  43b408:	e5831034 	str	r1, [r3, #52]
  43b40c:	e594002c 	ldr	r0, [r4, #44]
  43b410:	e594107c 	ldr	r1, [r4, #124]
  43b414:	e5973000 	ldr	r3, [r7]
  43b418:	e58d5000 	str	r5, [sp]
  43b41c:	eb06c178 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b420:	e594302c 	ldr	r3, [r4, #44]
  43b424:	e1a02005 	mov	r2, r5
  43b428:	e5836034 	str	r6, [r3, #52]
  43b42c:	e5835028 	str	r5, [r3, #40]
  43b430:	e583502c 	str	r5, [r3, #44]
  43b434:	e5836030 	str	r6, [r3, #48]
  43b438:	e594302c 	ldr	r3, [r4, #44]
  43b43c:	e5941094 	ldr	r1, [r4, #148]
  43b440:	e594008c 	ldr	r0, [r4, #140]
  43b444:	e594e090 	ldr	lr, [r4, #144]
  43b448:	e594c098 	ldr	ip, [r4, #152]
  43b44c:	e5830028 	str	r0, [r3, #40]
  43b450:	e583e02c 	str	lr, [r3, #44]
  43b454:	e583c034 	str	ip, [r3, #52]
  43b458:	e5831030 	str	r1, [r3, #48]
  43b45c:	e5973000 	ldr	r3, [r7]
  43b460:	e594002c 	ldr	r0, [r4, #44]
  43b464:	e5941080 	ldr	r1, [r4, #128]
  43b468:	e58d5000 	str	r5, [sp]
  43b46c:	eb06c164 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b470:	e594302c 	ldr	r3, [r4, #44]
  43b474:	e1a00004 	mov	r0, r4
  43b478:	e5836034 	str	r6, [r3, #52]
  43b47c:	e583502c 	str	r5, [r3, #44]
  43b480:	e5835028 	str	r5, [r3, #40]
  43b484:	e5836030 	str	r6, [r3, #48]
  43b488:	e28dd00c 	add	sp, sp, #12	; 0xc
  43b48c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  43b490:	eaffdd33 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  43b494:	00a4a13c 	.word	0x00a4a13c
  43b498:	00003c28 	.word	0x00003c28
  43b49c:	00001dc0 	.word	0x00001dc0
