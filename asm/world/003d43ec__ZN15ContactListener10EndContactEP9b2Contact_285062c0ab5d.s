/* _ZN15ContactListener10EndContactEP9b2Contact
 * ContactListener::EndContact(b2Contact*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12358
 * Address: 0x003d43ec  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12358
 * Status: analysis listing
 */

003d43ec <_ZN15ContactListener10EndContactEP9b2Contact>:
  3d43ec:	e92d00f0 	push	{r4, r5, r6, r7}
  3d43f0:	e5913030 	ldr	r3, [r1, #48]
  3d43f4:	e5932020 	ldr	r2, [r3, #32]
  3d43f8:	e5d3c03a 	ldrb	ip, [r3, #58]
  3d43fc:	e59200a4 	ldr	r0, [r2, #164]
  3d4400:	e5912034 	ldr	r2, [r1, #52]
  3d4404:	e3500000 	cmp	r0, #0	; 0x0
  3d4408:	e5921020 	ldr	r1, [r2, #32]
  3d440c:	15900000 	ldrne	r0, [r0]
  3d4410:	e59110a4 	ldr	r1, [r1, #164]
  3d4414:	e3510000 	cmp	r1, #0	; 0x0
  3d4418:	15911000 	ldrne	r1, [r1]
  3d441c:	e35c0000 	cmp	ip, #0	; 0x0
  3d4420:	0a00000d 	beq	3d445c <_ZN15ContactListener10EndContactEP9b2Contact+0x70>
  3d4424:	e5933024 	ldr	r3, [r3, #36]
  3d4428:	e5933004 	ldr	r3, [r3, #4]
  3d442c:	e3530000 	cmp	r3, #0	; 0x0
  3d4430:	1a000009 	bne	3d445c <_ZN15ContactListener10EndContactEP9b2Contact+0x70>
  3d4434:	e5903050 	ldr	r3, [r0, #80]
  3d4438:	e59f41f8 	ldr	r4, [pc, #504]	; 3d4638 <_ZN15ContactListener10EndContactEP9b2Contact+0x24c>
  3d443c:	e79f4004 	ldr	r4, [pc, r4]
  3d4440:	e1a05303 	lsl	r5, r3, #6
  3d4444:	e5944010 	ldr	r4, [r4, #16]
  3d4448:	e0453183 	sub	r3, r5, r3, lsl #3
  3d444c:	e0843003 	add	r3, r4, r3
  3d4450:	e5933010 	ldr	r3, [r3, #16]
  3d4454:	e3530007 	cmp	r3, #7	; 0x7
  3d4458:	0a00005e 	beq	3d45d8 <_ZN15ContactListener10EndContactEP9b2Contact+0x1ec>
  3d445c:	e5d2303a 	ldrb	r3, [r2, #58]
  3d4460:	e3530000 	cmp	r3, #0	; 0x0
  3d4464:	1a000014 	bne	3d44bc <_ZN15ContactListener10EndContactEP9b2Contact+0xd0>
  3d4468:	e35c0000 	cmp	ip, #0	; 0x0
  3d446c:	0a000025 	beq	3d4508 <_ZN15ContactListener10EndContactEP9b2Contact+0x11c>
  3d4470:	e3500000 	cmp	r0, #0	; 0x0
  3d4474:	0a000023 	beq	3d4508 <_ZN15ContactListener10EndContactEP9b2Contact+0x11c>
  3d4478:	e590204c 	ldr	r2, [r0, #76]
  3d447c:	e5d22020 	ldrb	r2, [r2, #32]
  3d4480:	e3520000 	cmp	r2, #0	; 0x0
  3d4484:	0a00001f 	beq	3d4508 <_ZN15ContactListener10EndContactEP9b2Contact+0x11c>
  3d4488:	e3510000 	cmp	r1, #0	; 0x0
  3d448c:	0a00001d 	beq	3d4508 <_ZN15ContactListener10EndContactEP9b2Contact+0x11c>
  3d4490:	e3530000 	cmp	r3, #0	; 0x0
  3d4494:	1a000006 	bne	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4498:	e591304c 	ldr	r3, [r1, #76]
  3d449c:	e5d32020 	ldrb	r2, [r3, #32]
  3d44a0:	e3520000 	cmp	r2, #0	; 0x0
  3d44a4:	0a00004f 	beq	3d45e8 <_ZN15ContactListener10EndContactEP9b2Contact+0x1fc>
  3d44a8:	e5903108 	ldr	r3, [r0, #264]
  3d44ac:	e2433001 	sub	r3, r3, #1	; 0x1
  3d44b0:	e5803108 	str	r3, [r0, #264]
  3d44b4:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3d44b8:	e12fff1e 	bx	lr
  3d44bc:	e5922024 	ldr	r2, [r2, #36]
  3d44c0:	e5922004 	ldr	r2, [r2, #4]
  3d44c4:	e3520000 	cmp	r2, #0	; 0x0
  3d44c8:	1affffe6 	bne	3d4468 <_ZN15ContactListener10EndContactEP9b2Contact+0x7c>
  3d44cc:	e5912050 	ldr	r2, [r1, #80]
  3d44d0:	e59f4164 	ldr	r4, [pc, #356]	; 3d463c <_ZN15ContactListener10EndContactEP9b2Contact+0x250>
  3d44d4:	e79f4004 	ldr	r4, [pc, r4]
  3d44d8:	e1a05302 	lsl	r5, r2, #6
  3d44dc:	e5944010 	ldr	r4, [r4, #16]
  3d44e0:	e0452182 	sub	r2, r5, r2, lsl #3
  3d44e4:	e0842002 	add	r2, r4, r2
  3d44e8:	e5922010 	ldr	r2, [r2, #16]
  3d44ec:	e3520007 	cmp	r2, #7	; 0x7
  3d44f0:	1affffdc 	bne	3d4468 <_ZN15ContactListener10EndContactEP9b2Contact+0x7c>
  3d44f4:	e35c0000 	cmp	ip, #0	; 0x0
  3d44f8:	1affffed 	bne	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d44fc:	e1a00001 	mov	r0, r1
  3d4500:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3d4504:	ea04513e 	b	4e8a04 <_ZN10Helicopter21cleanupRotorCollisionEv>
  3d4508:	e3530000 	cmp	r3, #0	; 0x0
  3d450c:	0a000011 	beq	3d4558 <_ZN15ContactListener10EndContactEP9b2Contact+0x16c>
  3d4510:	e3510000 	cmp	r1, #0	; 0x0
  3d4514:	0affffe6 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4518:	e591304c 	ldr	r3, [r1, #76]
  3d451c:	e5d33020 	ldrb	r3, [r3, #32]
  3d4520:	e3530000 	cmp	r3, #0	; 0x0
  3d4524:	0a00000b 	beq	3d4558 <_ZN15ContactListener10EndContactEP9b2Contact+0x16c>
  3d4528:	e3500000 	cmp	r0, #0	; 0x0
  3d452c:	0affffe0 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4530:	e35c0000 	cmp	ip, #0	; 0x0
  3d4534:	1affffde 	bne	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4538:	e590304c 	ldr	r3, [r0, #76]
  3d453c:	e5d32020 	ldrb	r2, [r3, #32]
  3d4540:	e3520000 	cmp	r2, #0	; 0x0
  3d4544:	0a00002f 	beq	3d4608 <_ZN15ContactListener10EndContactEP9b2Contact+0x21c>
  3d4548:	e5913108 	ldr	r3, [r1, #264]
  3d454c:	e2433001 	sub	r3, r3, #1	; 0x1
  3d4550:	e5813108 	str	r3, [r1, #264]
  3d4554:	eaffffd6 	b	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4558:	e3510000 	cmp	r1, #0	; 0x0
  3d455c:	13500000 	cmpne	r0, #0	; 0x0
  3d4560:	0affffd3 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4564:	e590304c 	ldr	r3, [r0, #76]
  3d4568:	e5d33020 	ldrb	r3, [r3, #32]
  3d456c:	e3530000 	cmp	r3, #0	; 0x0
  3d4570:	0affffcf 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4574:	e591304c 	ldr	r3, [r1, #76]
  3d4578:	e5d33020 	ldrb	r3, [r3, #32]
  3d457c:	e3530000 	cmp	r3, #0	; 0x0
  3d4580:	0affffcb 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4584:	e5d03368 	ldrb	r3, [r0, #872]
  3d4588:	e3530000 	cmp	r3, #0	; 0x0
  3d458c:	13a02000 	movne	r2, #0	; 0x0
  3d4590:	1a000004 	bne	3d45a8 <_ZN15ContactListener10EndContactEP9b2Contact+0x1bc>
  3d4594:	e5d02369 	ldrb	r2, [r0, #873]
  3d4598:	e3520000 	cmp	r2, #0	; 0x0
  3d459c:	11a02000 	movne	r2, r0
  3d45a0:	01a00002 	moveq	r0, r2
  3d45a4:	11a00003 	movne	r0, r3
  3d45a8:	e5d13368 	ldrb	r3, [r1, #872]
  3d45ac:	e3530000 	cmp	r3, #0	; 0x0
  3d45b0:	1a00001c 	bne	3d4628 <_ZN15ContactListener10EndContactEP9b2Contact+0x23c>
  3d45b4:	e5d13369 	ldrb	r3, [r1, #873]
  3d45b8:	e3530000 	cmp	r3, #0	; 0x0
  3d45bc:	0affffbc 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d45c0:	e2503000 	subs	r3, r0, #0	; 0x0
  3d45c4:	13a03001 	movne	r3, #1	; 0x1
  3d45c8:	e3530000 	cmp	r3, #0	; 0x0
  3d45cc:	0affffb8 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d45d0:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3d45d4:	ea094cee 	b	627994 <_ZN7Vehicle12cleanupCrushEv>
  3d45d8:	e5d2303a 	ldrb	r3, [r2, #58]
  3d45dc:	e3530000 	cmp	r3, #0	; 0x0
  3d45e0:	1affffb3 	bne	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d45e4:	eaffffc5 	b	3d4500 <_ZN15ContactListener10EndContactEP9b2Contact+0x114>
  3d45e8:	e1c361d8 	ldrd	r6, [r3, #24]
  3d45ec:	e3a04002 	mov	r4, #2	; 0x2
  3d45f0:	e3a05000 	mov	r5, #0	; 0x0
  3d45f4:	e0062004 	and	r2, r6, r4
  3d45f8:	e0073005 	and	r3, r7, r5
  3d45fc:	e1921003 	orrs	r1, r2, r3
  3d4600:	0affffab 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4604:	eaffffa7 	b	3d44a8 <_ZN15ContactListener10EndContactEP9b2Contact+0xbc>
  3d4608:	e1c361d8 	ldrd	r6, [r3, #24]
  3d460c:	e3a04002 	mov	r4, #2	; 0x2
  3d4610:	e3a05000 	mov	r5, #0	; 0x0
  3d4614:	e0062004 	and	r2, r6, r4
  3d4618:	e0073005 	and	r3, r7, r5
  3d461c:	e1920003 	orrs	r0, r2, r3
  3d4620:	0affffa3 	beq	3d44b4 <_ZN15ContactListener10EndContactEP9b2Contact+0xc8>
  3d4624:	eaffffc7 	b	3d4548 <_ZN15ContactListener10EndContactEP9b2Contact+0x15c>
  3d4628:	e2523000 	subs	r3, r2, #0	; 0x0
  3d462c:	13a03001 	movne	r3, #1	; 0x1
  3d4630:	e1a00001 	mov	r0, r1
  3d4634:	eaffffe3 	b	3d45c8 <_ZN15ContactListener10EndContactEP9b2Contact+0x1dc>
  3d4638:	00ab4668 	.word	0x00ab4668
  3d463c:	00ab45d0 	.word	0x00ab45d0
