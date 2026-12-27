/* _ZN7Vehicle13DoorsAndSeatsD1Ev
 * Vehicle::DoorsAndSeats::~DoorsAndSeats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28373
 * Address: 0x0061935c  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 28373
 * Status: analysis listing
 */

0061935c <_ZN7Vehicle13DoorsAndSeatsD1Ev>:
  61935c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  619360:	e5903000 	ldr	r3, [r0]
  619364:	e59fa2c4 	ldr	sl, [pc, #708]	; 619630 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x2d4>
  619368:	e1a08000 	mov	r8, r0
  61936c:	e3530000 	cmp	r3, #0	; 0x0
  619370:	e24dd00c 	sub	sp, sp, #12	; 0xc
  619374:	e08fa00a 	add	sl, pc, sl
  619378:	d5900004 	ldrle	r0, [r0, #4]
  61937c:	da00006d 	ble	619538 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1dc>
  619380:	e59f22ac 	ldr	r2, [pc, #684]	; 619634 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x2d8>
  619384:	e3a07000 	mov	r7, #0	; 0x0
  619388:	e5980004 	ldr	r0, [r8, #4]
  61938c:	e58d2004 	str	r2, [sp, #4]
  619390:	e7906107 	ldr	r6, [r0, r7, lsl #2]
  619394:	e3560000 	cmp	r6, #0	; 0x0
  619398:	0a000063 	beq	61952c <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1d0>
  61939c:	e596503c 	ldr	r5, [r6, #60]
  6193a0:	e596b040 	ldr	fp, [r6, #64]
  6193a4:	e155000b 	cmp	r5, fp
  6193a8:	059d3004 	ldreq	r3, [sp, #4]
  6193ac:	079a4003 	ldreq	r4, [sl, r3]
  6193b0:	0a000007 	beq	6193d4 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x78>
  6193b4:	e59d2004 	ldr	r2, [sp, #4]
  6193b8:	e79a4002 	ldr	r4, [sl, r2]
  6193bc:	e4959004 	ldr	r9, [r5], #4
  6193c0:	e249900c 	sub	r9, r9, #12	; 0xc
  6193c4:	e1590004 	cmp	r9, r4
  6193c8:	1a000062 	bne	619558 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1fc>
  6193cc:	e15b0005 	cmp	fp, r5
  6193d0:	1afffff9 	bne	6193bc <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x60>
  6193d4:	e596003c 	ldr	r0, [r6, #60]
  6193d8:	e3500000 	cmp	r0, #0	; 0x0
  6193dc:	0a000001 	beq	6193e8 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x8c>
  6193e0:	e3a01000 	mov	r1, #0	; 0x0
  6193e4:	ebf5cbe5 	bl	38c380 <_Z10CustomFreePvi>
  6193e8:	e5965030 	ldr	r5, [r6, #48]
  6193ec:	e5969034 	ldr	r9, [r6, #52]
  6193f0:	e1550009 	cmp	r5, r9
  6193f4:	0a000008 	beq	61941c <_ZN7Vehicle13DoorsAndSeatsD1Ev+0xc0>
  6193f8:	e5953000 	ldr	r3, [r5]
  6193fc:	e3a01000 	mov	r1, #0	; 0x0
  619400:	e285500c 	add	r5, r5, #12	; 0xc
  619404:	e1530001 	cmp	r3, r1
  619408:	e1a00003 	mov	r0, r3
  61940c:	0a000000 	beq	619414 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0xb8>
  619410:	ebf5cbda 	bl	38c380 <_Z10CustomFreePvi>
  619414:	e1590005 	cmp	r9, r5
  619418:	1afffff6 	bne	6193f8 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x9c>
  61941c:	e5960030 	ldr	r0, [r6, #48]
  619420:	e3500000 	cmp	r0, #0	; 0x0
  619424:	0a000001 	beq	619430 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0xd4>
  619428:	e3a01000 	mov	r1, #0	; 0x0
  61942c:	ebf5cbd3 	bl	38c380 <_Z10CustomFreePvi>
  619430:	e596502c 	ldr	r5, [r6, #44]
  619434:	e245500c 	sub	r5, r5, #12	; 0xc
  619438:	e1550004 	cmp	r5, r4
  61943c:	1a00004e 	bne	61957c <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x220>
  619440:	e5965020 	ldr	r5, [r6, #32]
  619444:	e5969024 	ldr	r9, [r6, #36]
  619448:	e1550009 	cmp	r5, r9
  61944c:	0a000008 	beq	619474 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x118>
  619450:	e5953000 	ldr	r3, [r5]
  619454:	e3a01000 	mov	r1, #0	; 0x0
  619458:	e285500c 	add	r5, r5, #12	; 0xc
  61945c:	e1530001 	cmp	r3, r1
  619460:	e1a00003 	mov	r0, r3
  619464:	0a000000 	beq	61946c <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x110>
  619468:	ebf5cbc4 	bl	38c380 <_Z10CustomFreePvi>
  61946c:	e1590005 	cmp	r9, r5
  619470:	1afffff6 	bne	619450 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0xf4>
  619474:	e5960020 	ldr	r0, [r6, #32]
  619478:	e3500000 	cmp	r0, #0	; 0x0
  61947c:	0a000001 	beq	619488 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x12c>
  619480:	e3a01000 	mov	r1, #0	; 0x0
  619484:	ebf5cbbd 	bl	38c380 <_Z10CustomFreePvi>
  619488:	e596501c 	ldr	r5, [r6, #28]
  61948c:	e245500c 	sub	r5, r5, #12	; 0xc
  619490:	e1550004 	cmp	r5, r4
  619494:	1a000041 	bne	6195a0 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x244>
  619498:	e5965010 	ldr	r5, [r6, #16]
  61949c:	e596b014 	ldr	fp, [r6, #20]
  6194a0:	e155000b 	cmp	r5, fp
  6194a4:	0a000005 	beq	6194c0 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x164>
  6194a8:	e4959004 	ldr	r9, [r5], #4
  6194ac:	e249900c 	sub	r9, r9, #12	; 0xc
  6194b0:	e1590004 	cmp	r9, r4
  6194b4:	1a000042 	bne	6195c4 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x268>
  6194b8:	e15b0005 	cmp	fp, r5
  6194bc:	1afffff9 	bne	6194a8 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x14c>
  6194c0:	e5960010 	ldr	r0, [r6, #16]
  6194c4:	e3500000 	cmp	r0, #0	; 0x0
  6194c8:	0a000001 	beq	6194d4 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x178>
  6194cc:	e3a01000 	mov	r1, #0	; 0x0
  6194d0:	ebf5cbaa 	bl	38c380 <_Z10CustomFreePvi>
  6194d4:	e596500c 	ldr	r5, [r6, #12]
  6194d8:	e245500c 	sub	r5, r5, #12	; 0xc
  6194dc:	e1550004 	cmp	r5, r4
  6194e0:	1a000040 	bne	6195e8 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x28c>
  6194e4:	e8960820 	ldm	r6, {r5, fp}
  6194e8:	e155000b 	cmp	r5, fp
  6194ec:	0a000005 	beq	619508 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1ac>
  6194f0:	e4959004 	ldr	r9, [r5], #4
  6194f4:	e249900c 	sub	r9, r9, #12	; 0xc
  6194f8:	e1590004 	cmp	r9, r4
  6194fc:	1a000042 	bne	61960c <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x2b0>
  619500:	e15b0005 	cmp	fp, r5
  619504:	1afffff9 	bne	6194f0 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x194>
  619508:	e5960000 	ldr	r0, [r6]
  61950c:	e3500000 	cmp	r0, #0	; 0x0
  619510:	0a000001 	beq	61951c <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1c0>
  619514:	e3a01000 	mov	r1, #0	; 0x0
  619518:	ebf5cb98 	bl	38c380 <_Z10CustomFreePvi>
  61951c:	e1a00006 	mov	r0, r6
  619520:	ebf5cc4f 	bl	38c664 <_ZdlPv>
  619524:	e5983000 	ldr	r3, [r8]
  619528:	e5980004 	ldr	r0, [r8, #4]
  61952c:	e2877001 	add	r7, r7, #1	; 0x1
  619530:	e1570003 	cmp	r7, r3
  619534:	baffff95 	blt	619390 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x34>
  619538:	e3500000 	cmp	r0, #0	; 0x0
  61953c:	0a000000 	beq	619544 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1e8>
  619540:	ebf5cc49 	bl	38c66c <_ZdaPv>
  619544:	e3a03000 	mov	r3, #0	; 0x0
  619548:	e1a00008 	mov	r0, r8
  61954c:	e5883004 	str	r3, [r8, #4]
  619550:	e28dd00c 	add	sp, sp, #12	; 0xc
  619554:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  619558:	e3e01000 	mvn	r1, #0	; 0x0
  61955c:	e2890008 	add	r0, r9, #8	; 0x8
  619560:	eb19aa5e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  619564:	e3500000 	cmp	r0, #0	; 0x0
  619568:	caffff97 	bgt	6193cc <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x70>
  61956c:	e1a00009 	mov	r0, r9
  619570:	e3a01000 	mov	r1, #0	; 0x0
  619574:	ebf5cb81 	bl	38c380 <_Z10CustomFreePvi>
  619578:	eaffff93 	b	6193cc <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x70>
  61957c:	e2850008 	add	r0, r5, #8	; 0x8
  619580:	e3e01000 	mvn	r1, #0	; 0x0
  619584:	eb19aa55 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  619588:	e3500000 	cmp	r0, #0	; 0x0
  61958c:	caffffab 	bgt	619440 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0xe4>
  619590:	e1a00005 	mov	r0, r5
  619594:	e3a01000 	mov	r1, #0	; 0x0
  619598:	ebf5cb78 	bl	38c380 <_Z10CustomFreePvi>
  61959c:	eaffffa7 	b	619440 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0xe4>
  6195a0:	e2850008 	add	r0, r5, #8	; 0x8
  6195a4:	e3e01000 	mvn	r1, #0	; 0x0
  6195a8:	eb19aa4c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6195ac:	e3500000 	cmp	r0, #0	; 0x0
  6195b0:	caffffb8 	bgt	619498 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x13c>
  6195b4:	e1a00005 	mov	r0, r5
  6195b8:	e3a01000 	mov	r1, #0	; 0x0
  6195bc:	ebf5cb6f 	bl	38c380 <_Z10CustomFreePvi>
  6195c0:	eaffffb4 	b	619498 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x13c>
  6195c4:	e3e01000 	mvn	r1, #0	; 0x0
  6195c8:	e2890008 	add	r0, r9, #8	; 0x8
  6195cc:	eb19aa43 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6195d0:	e3500000 	cmp	r0, #0	; 0x0
  6195d4:	caffffb7 	bgt	6194b8 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x15c>
  6195d8:	e1a00009 	mov	r0, r9
  6195dc:	e3a01000 	mov	r1, #0	; 0x0
  6195e0:	ebf5cb66 	bl	38c380 <_Z10CustomFreePvi>
  6195e4:	eaffffb3 	b	6194b8 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x15c>
  6195e8:	e2850008 	add	r0, r5, #8	; 0x8
  6195ec:	e3e01000 	mvn	r1, #0	; 0x0
  6195f0:	eb19aa3a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6195f4:	e3500000 	cmp	r0, #0	; 0x0
  6195f8:	caffffb9 	bgt	6194e4 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x188>
  6195fc:	e1a00005 	mov	r0, r5
  619600:	e3a01000 	mov	r1, #0	; 0x0
  619604:	ebf5cb5d 	bl	38c380 <_Z10CustomFreePvi>
  619608:	eaffffb5 	b	6194e4 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x188>
  61960c:	e3e01000 	mvn	r1, #0	; 0x0
  619610:	e2890008 	add	r0, r9, #8	; 0x8
  619614:	eb19aa31 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  619618:	e3500000 	cmp	r0, #0	; 0x0
  61961c:	caffffb7 	bgt	619500 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1a4>
  619620:	e1a00009 	mov	r0, r9
  619624:	e3a01000 	mov	r1, #0	; 0x0
  619628:	ebf5cb54 	bl	38c380 <_Z10CustomFreePvi>
  61962c:	eaffffb3 	b	619500 <_ZN7Vehicle13DoorsAndSeatsD1Ev+0x1a4>
  619630:	0086c130 	.word	0x0086c130
  619634:	000041b8 	.word	0x000041b8
