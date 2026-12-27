/* _ZN15CControlManager6updateEv
 * CControlManager::update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17232
 * Address: 0x0043e4e4  Size: 0x270
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 17232
 * Status: analysis listing
 */

0043e4e4 <_ZN15CControlManager6updateEv>:
  43e4e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43e4e8:	e59f424c 	ldr	r4, [pc, #588]	; 43e73c <_ZN15CControlManager6updateEv+0x258>
  43e4ec:	e59f324c 	ldr	r3, [pc, #588]	; 43e740 <_ZN15CControlManager6updateEv+0x25c>
  43e4f0:	e1a05000 	mov	r5, r0
  43e4f4:	e08f4004 	add	r4, pc, r4
  43e4f8:	e7947003 	ldr	r7, [r4, r3]
  43e4fc:	e5973000 	ldr	r3, [r7]
  43e500:	e3130001 	tst	r3, #1	; 0x1
  43e504:	0a000014 	beq	43e55c <_ZN15CControlManager6updateEv+0x78>
  43e508:	e59f6234 	ldr	r6, [pc, #564]	; 43e744 <_ZN15CControlManager6updateEv+0x260>
  43e50c:	e7940006 	ldr	r0, [r4, r6]
  43e510:	eb0460fd 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43e514:	e3500000 	cmp	r0, #0	; 0x0
  43e518:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  43e51c:	e5953024 	ldr	r3, [r5, #36]
  43e520:	e3530006 	cmp	r3, #6	; 0x6
  43e524:	908ff103 	addls	pc, pc, r3, lsl #2
  43e528:	ea00000a 	b	43e558 <_ZN15CControlManager6updateEv+0x74>
  43e52c:	ea00001f 	b	43e5b0 <_ZN15CControlManager6updateEv+0xcc>
  43e530:	ea00002a 	b	43e5e0 <_ZN15CControlManager6updateEv+0xfc>
  43e534:	ea000032 	b	43e604 <_ZN15CControlManager6updateEv+0x120>
  43e538:	ea000006 	b	43e558 <_ZN15CControlManager6updateEv+0x74>
  43e53c:	ea00003e 	b	43e63c <_ZN15CControlManager6updateEv+0x158>
  43e540:	ea000052 	b	43e690 <_ZN15CControlManager6updateEv+0x1ac>
  43e544:	eaffffff 	b	43e548 <_ZN15CControlManager6updateEv+0x64>
  43e548:	e595302c 	ldr	r3, [r5, #44]
  43e54c:	e3a02000 	mov	r2, #0	; 0x0
  43e550:	e5852024 	str	r2, [r5, #36]
  43e554:	e5853028 	str	r3, [r5, #40]
  43e558:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e55c:	e1a00007 	mov	r0, r7
  43e560:	ebfcca54 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43e564:	e3500000 	cmp	r0, #0	; 0x0
  43e568:	0affffe6 	beq	43e508 <_ZN15CControlManager6updateEv+0x24>
  43e56c:	e59f61d0 	ldr	r6, [pc, #464]	; 43e744 <_ZN15CControlManager6updateEv+0x260>
  43e570:	e7948006 	ldr	r8, [r4, r6]
  43e574:	e1a00008 	mov	r0, r8
  43e578:	eb044b18 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  43e57c:	e1a00007 	mov	r0, r7
  43e580:	ebfccafa 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43e584:	e59f31bc 	ldr	r3, [pc, #444]	; 43e748 <_ZN15CControlManager6updateEv+0x264>
  43e588:	e1a00008 	mov	r0, r8
  43e58c:	e7941003 	ldr	r1, [r4, r3]
  43e590:	e59f31b4 	ldr	r3, [pc, #436]	; 43e74c <_ZN15CControlManager6updateEv+0x268>
  43e594:	e7942003 	ldr	r2, [r4, r3]
  43e598:	ebfcc920 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43e59c:	e7940006 	ldr	r0, [r4, r6]
  43e5a0:	eb0460d9 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43e5a4:	e3500000 	cmp	r0, #0	; 0x0
  43e5a8:	0affffdb 	beq	43e51c <_ZN15CControlManager6updateEv+0x38>
  43e5ac:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e5b0:	e5953028 	ldr	r3, [r5, #40]
  43e5b4:	e3a02001 	mov	r2, #1	; 0x1
  43e5b8:	e5c52021 	strb	r2, [r5, #33]
  43e5bc:	e3530005 	cmp	r3, #5	; 0x5
  43e5c0:	908ff103 	addls	pc, pc, r3, lsl #2
  43e5c4:	ea00003f 	b	43e6c8 <_ZN15CControlManager6updateEv+0x1e4>
  43e5c8:	ea000058 	b	43e730 <_ZN15CControlManager6updateEv+0x24c>
  43e5cc:	ea000054 	b	43e724 <_ZN15CControlManager6updateEv+0x240>
  43e5d0:	ea000050 	b	43e718 <_ZN15CControlManager6updateEv+0x234>
  43e5d4:	ea00004c 	b	43e70c <_ZN15CControlManager6updateEv+0x228>
  43e5d8:	ea00003a 	b	43e6c8 <_ZN15CControlManager6updateEv+0x1e4>
  43e5dc:	ea000037 	b	43e6c0 <_ZN15CControlManager6updateEv+0x1dc>
  43e5e0:	e5953000 	ldr	r3, [r5]
  43e5e4:	e1a00003 	mov	r0, r3
  43e5e8:	e5933000 	ldr	r3, [r3]
  43e5ec:	e1a0e00f 	mov	lr, pc
  43e5f0:	e593f014 	ldr	pc, [r3, #20]
  43e5f4:	e3500000 	cmp	r0, #0	; 0x0
  43e5f8:	13a03002 	movne	r3, #2	; 0x2
  43e5fc:	15853024 	strne	r3, [r5, #36]
  43e600:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e604:	e59f3144 	ldr	r3, [pc, #324]	; 43e750 <_ZN15CControlManager6updateEv+0x26c>
  43e608:	e3a02001 	mov	r2, #1	; 0x1
  43e60c:	e7943003 	ldr	r3, [r4, r3]
  43e610:	e5c32000 	strb	r2, [r3]
  43e614:	e5953000 	ldr	r3, [r5]
  43e618:	e1a00003 	mov	r0, r3
  43e61c:	e5933000 	ldr	r3, [r3]
  43e620:	e1a0e00f 	mov	lr, pc
  43e624:	e593f01c 	ldr	pc, [r3, #28]
  43e628:	e3a03000 	mov	r3, #0	; 0x0
  43e62c:	e5c53021 	strb	r3, [r5, #33]
  43e630:	e3a03003 	mov	r3, #3	; 0x3
  43e634:	e5853024 	str	r3, [r5, #36]
  43e638:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e63c:	e59f310c 	ldr	r3, [pc, #268]	; 43e750 <_ZN15CControlManager6updateEv+0x26c>
  43e640:	e3a02000 	mov	r2, #0	; 0x0
  43e644:	e7943003 	ldr	r3, [r4, r3]
  43e648:	e5c32000 	strb	r2, [r3]
  43e64c:	e3a02001 	mov	r2, #1	; 0x1
  43e650:	e5953000 	ldr	r3, [r5]
  43e654:	e5c52021 	strb	r2, [r5, #33]
  43e658:	e3530000 	cmp	r3, #0	; 0x0
  43e65c:	0a000008 	beq	43e684 <_ZN15CControlManager6updateEv+0x1a0>
  43e660:	e1a00003 	mov	r0, r3
  43e664:	e5933000 	ldr	r3, [r3]
  43e668:	e1a0e00f 	mov	lr, pc
  43e66c:	e593f020 	ldr	pc, [r3, #32]
  43e670:	e5953000 	ldr	r3, [r5]
  43e674:	e1a00003 	mov	r0, r3
  43e678:	e5933000 	ldr	r3, [r3]
  43e67c:	e1a0e00f 	mov	lr, pc
  43e680:	e593f010 	ldr	pc, [r3, #16]
  43e684:	e3a03005 	mov	r3, #5	; 0x5
  43e688:	e5853024 	str	r3, [r5, #36]
  43e68c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e690:	e5953000 	ldr	r3, [r5]
  43e694:	e3530000 	cmp	r3, #0	; 0x0
  43e698:	0a000005 	beq	43e6b4 <_ZN15CControlManager6updateEv+0x1d0>
  43e69c:	e1a00003 	mov	r0, r3
  43e6a0:	e5933000 	ldr	r3, [r3]
  43e6a4:	e1a0e00f 	mov	lr, pc
  43e6a8:	e593f018 	ldr	pc, [r3, #24]
  43e6ac:	e3500000 	cmp	r0, #0	; 0x0
  43e6b0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  43e6b4:	e3a03006 	mov	r3, #6	; 0x6
  43e6b8:	e5853024 	str	r3, [r5, #36]
  43e6bc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e6c0:	e5953018 	ldr	r3, [r5, #24]
  43e6c4:	e5853000 	str	r3, [r5]
  43e6c8:	e5d53023 	ldrb	r3, [r5, #35]
  43e6cc:	e3530000 	cmp	r3, #0	; 0x0
  43e6d0:	e5953000 	ldr	r3, [r5]
  43e6d4:	1309199a 	movwne	r1, #39322	; 0x999a
  43e6d8:	03001000 	movweq	r1, #0	; 0x0
  43e6dc:	11a00003 	movne	r0, r3
  43e6e0:	03a02001 	moveq	r2, #1	; 0x1
  43e6e4:	01a00003 	moveq	r0, r3
  43e6e8:	05c52022 	strbeq	r2, [r5, #34]
  43e6ec:	13431e99 	movtne	r1, #16025	; 0x3e99
  43e6f0:	e5933000 	ldr	r3, [r3]
  43e6f4:	034b1f80 	movteq	r1, #49024	; 0xbf80
  43e6f8:	e1a0e00f 	mov	lr, pc
  43e6fc:	e593f00c 	ldr	pc, [r3, #12]
  43e700:	e3a03001 	mov	r3, #1	; 0x1
  43e704:	e5853024 	str	r3, [r5, #36]
  43e708:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43e70c:	e5953010 	ldr	r3, [r5, #16]
  43e710:	e5853000 	str	r3, [r5]
  43e714:	eaffffeb 	b	43e6c8 <_ZN15CControlManager6updateEv+0x1e4>
  43e718:	e595300c 	ldr	r3, [r5, #12]
  43e71c:	e5853000 	str	r3, [r5]
  43e720:	eaffffe8 	b	43e6c8 <_ZN15CControlManager6updateEv+0x1e4>
  43e724:	e5953008 	ldr	r3, [r5, #8]
  43e728:	e5853000 	str	r3, [r5]
  43e72c:	eaffffe5 	b	43e6c8 <_ZN15CControlManager6updateEv+0x1e4>
  43e730:	e5953004 	ldr	r3, [r5, #4]
  43e734:	e5853000 	str	r3, [r5]
  43e738:	eaffffe2 	b	43e6c8 <_ZN15CControlManager6updateEv+0x1e4>
  43e73c:	00a46fb0 	.word	0x00a46fb0
  43e740:	00001684 	.word	0x00001684
  43e744:	00000e9c 	.word	0x00000e9c
  43e748:	00004830 	.word	0x00004830
  43e74c:	00001838 	.word	0x00001838
  43e750:	00001de4 	.word	0x00001de4
