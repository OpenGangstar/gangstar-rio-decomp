/* _ZN13LightsManager16getFirstValidIdsERiS0_S0_
 * LightsManager::getFirstValidIds(int&, int&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34391
 * Address: 0x005124f4  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 34391
 * Status: analysis listing
 */

005124f4 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_>:
  5124f4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5124f8:	e1a0a003 	mov	sl, r3
  5124fc:	e3e03000 	mvn	r3, #0	; 0x0
  512500:	e58a3000 	str	r3, [sl]
  512504:	e5823000 	str	r3, [r2]
  512508:	e5913000 	ldr	r3, [r1]
  51250c:	e3730001 	cmn	r3, #1	; 0x1
  512510:	0a00002b 	beq	5125c4 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0xd0>
  512514:	e5901000 	ldr	r1, [r0]
  512518:	e0833103 	add	r3, r3, r3, lsl #2
  51251c:	e0813183 	add	r3, r1, r3, lsl #3
  512520:	e593001c 	ldr	r0, [r3, #28]
  512524:	e5931018 	ldr	r1, [r3, #24]
  512528:	e0611000 	rsb	r1, r1, r0
  51252c:	e1a011c1 	asr	r1, r1, #3
  512530:	e0810181 	add	r0, r1, r1, lsl #3
  512534:	e0811080 	add	r1, r1, r0, lsl #1
  512538:	e0611481 	rsb	r1, r1, r1, lsl #9
  51253c:	e0811901 	add	r1, r1, r1, lsl #18
  512540:	e3510000 	cmp	r1, #0	; 0x0
  512544:	13a01000 	movne	r1, #0	; 0x0
  512548:	05921000 	ldreq	r1, [r2]
  51254c:	e5821000 	str	r1, [r2]
  512550:	e5938010 	ldr	r8, [r3, #16]
  512554:	e593600c 	ldr	r6, [r3, #12]
  512558:	e0668008 	rsb	r8, r6, r8
  51255c:	e1b08148 	asrs	r8, r8, #2
  512560:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  512564:	e59f70d4 	ldr	r7, [pc, #212]	; 512640 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x14c>
  512568:	e3a03000 	mov	r3, #0	; 0x0
  51256c:	e1a04003 	mov	r4, r3
  512570:	e08f7007 	add	r7, pc, r7
  512574:	ea000005 	b	512590 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x9c>
  512578:	e3550007 	cmp	r5, #7	; 0x7
  51257c:	1a00000d 	bne	5125b8 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0xc4>
  512580:	e2844001 	add	r4, r4, #1	; 0x1
  512584:	e1580004 	cmp	r8, r4
  512588:	e1a03004 	mov	r3, r4
  51258c:	9a00000b 	bls	5125c0 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0xcc>
  512590:	e7963103 	ldr	r3, [r6, r3, lsl #2]
  512594:	e1a01007 	mov	r1, r7
  512598:	e1a00003 	mov	r0, r3
  51259c:	e513500c 	ldr	r5, [r3, #-12]
  5125a0:	e3550007 	cmp	r5, #7	; 0x7
  5125a4:	31a02005 	movcc	r2, r5
  5125a8:	23a02007 	movcs	r2, #7	; 0x7
  5125ac:	ebf979d8 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5125b0:	e3500000 	cmp	r0, #0	; 0x0
  5125b4:	0affffef 	beq	512578 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x84>
  5125b8:	e58a4000 	str	r4, [sl]
  5125bc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5125c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5125c4:	e5905000 	ldr	r5, [r0]
  5125c8:	e5903004 	ldr	r3, [r0, #4]
  5125cc:	e0653003 	rsb	r3, r5, r3
  5125d0:	e1a031c3 	asr	r3, r3, #3
  5125d4:	e0836083 	add	r6, r3, r3, lsl #1
  5125d8:	e0866206 	add	r6, r6, r6, lsl #4
  5125dc:	e0866406 	add	r6, r6, r6, lsl #8
  5125e0:	e0866806 	add	r6, r6, r6, lsl #16
  5125e4:	e0936106 	adds	r6, r3, r6, lsl #2
  5125e8:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5125ec:	e5d53024 	ldrb	r3, [r5, #36]
  5125f0:	e3530000 	cmp	r3, #0	; 0x0
  5125f4:	13a0c028 	movne	ip, #40	; 0x28
  5125f8:	13a03000 	movne	r3, #0	; 0x0
  5125fc:	1a000003 	bne	512610 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x11c>
  512600:	ea00000c 	b	512638 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x144>
  512604:	e5d44024 	ldrb	r4, [r4, #36]
  512608:	e3540000 	cmp	r4, #0	; 0x0
  51260c:	0a000005 	beq	512628 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x134>
  512610:	e2833001 	add	r3, r3, #1	; 0x1
  512614:	e085400c 	add	r4, r5, ip
  512618:	e1530006 	cmp	r3, r6
  51261c:	e28cc028 	add	ip, ip, #40	; 0x28
  512620:	1afffff7 	bne	512604 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x110>
  512624:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  512628:	e3730001 	cmn	r3, #1	; 0x1
  51262c:	e5813000 	str	r3, [r1]
  512630:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  512634:	eaffffb6 	b	512514 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x20>
  512638:	e5813000 	str	r3, [r1]
  51263c:	eaffffb4 	b	512514 <_ZN13LightsManager16getFirstValidIdsERiS0_S0_+0x20>
  512640:	00831bdc 	.word	0x00831bdc
