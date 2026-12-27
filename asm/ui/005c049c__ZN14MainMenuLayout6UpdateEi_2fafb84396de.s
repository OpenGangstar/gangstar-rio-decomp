/* _ZN14MainMenuLayout6UpdateEi
 * MainMenuLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7641
 * Address: 0x005c049c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7641
 * Status: analysis listing
 */

005c049c <_ZN14MainMenuLayout6UpdateEi>:
  5c049c:	e92d4070 	push	{r4, r5, r6, lr}
  5c04a0:	ebffed05 	bl	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
  5c04a4:	ebf74158 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c04a8:	e5d030bc 	ldrb	r3, [r0, #188]
  5c04ac:	e1a04000 	mov	r4, r0
  5c04b0:	e3530000 	cmp	r3, #0	; 0x0
  5c04b4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5c04b8:	e59f3088 	ldr	r3, [pc, #136]	; 5c0548 <_ZN14MainMenuLayout6UpdateEi+0xac>
  5c04bc:	e79f3003 	ldr	r3, [pc, r3]
  5c04c0:	e5933000 	ldr	r3, [r3]
  5c04c4:	e3530000 	cmp	r3, #0	; 0x0
  5c04c8:	1a000007 	bne	5c04ec <_ZN14MainMenuLayout6UpdateEi+0x50>
  5c04cc:	e59030c0 	ldr	r3, [r0, #192]
  5c04d0:	e3530002 	cmp	r3, #2	; 0x2
  5c04d4:	0a000016 	beq	5c0534 <_ZN14MainMenuLayout6UpdateEi+0x98>
  5c04d8:	e3a03000 	mov	r3, #0	; 0x0
  5c04dc:	e5c430f8 	strb	r3, [r4, #248]
  5c04e0:	e5c430bc 	strb	r3, [r4, #188]
  5c04e4:	e58430c0 	str	r3, [r4, #192]
  5c04e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c04ec:	ebf7427a 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5c04f0:	e59f1054 	ldr	r1, [pc, #84]	; 5c054c <_ZN14MainMenuLayout6UpdateEi+0xb0>
  5c04f4:	e3a0205f 	mov	r2, #95	; 0x5f
  5c04f8:	e3a03001 	mov	r3, #1	; 0x1
  5c04fc:	e08f1001 	add	r1, pc, r1
  5c0500:	e1a04000 	mov	r4, r0
  5c0504:	e3a00004 	mov	r0, #4	; 0x4
  5c0508:	ebf72f67 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5c050c:	e1a05000 	mov	r5, r0
  5c0510:	ebf7e4cb 	bl	3b9844 <_ZN21GSBlockingReviewPopupC1Ev>
  5c0514:	e1a00004 	mov	r0, r4
  5c0518:	e1a01005 	mov	r1, r5
  5c051c:	ebf79738 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5c0520:	e59f3028 	ldr	r3, [pc, #40]	; 5c0550 <_ZN14MainMenuLayout6UpdateEi+0xb4>
  5c0524:	e3a02000 	mov	r2, #0	; 0x0
  5c0528:	e79f3003 	ldr	r3, [pc, r3]
  5c052c:	e5c32000 	strb	r2, [r3]
  5c0530:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c0534:	e59f3018 	ldr	r3, [pc, #24]	; 5c0554 <_ZN14MainMenuLayout6UpdateEi+0xb8>
  5c0538:	e79f3003 	ldr	r3, [pc, r3]
  5c053c:	e5930000 	ldr	r0, [r3]
  5c0540:	ebf74835 	bl	39261c <_ZN11Application4QuitEv>
  5c0544:	eaffffe3 	b	5c04d8 <_ZN14MainMenuLayout6UpdateEi+0x3c>
  5c0548:	008c7ea8 	.word	0x008c7ea8
  5c054c:	00769f54 	.word	0x00769f54
  5c0550:	008c917c 	.word	0x008c917c
  5c0554:	008c974c 	.word	0x008c974c
