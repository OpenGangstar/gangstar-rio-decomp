/* _ZN7Vehicle16persistCollisionEiPS_
 * Vehicle::persistCollision(int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14393
 * Address: 0x00627484  Size: 0x2f8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 14393
 * Status: analysis listing
 */

00627484 <_ZN7Vehicle16persistCollisionEiPS_>:
  627484:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  627488:	ed2d8b02 	vstmdb	sp!, {d8}
  62748c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  627490:	e1a0a000 	mov	sl, r0
  627494:	e58d1004 	str	r1, [sp, #4]
  627498:	e5d05368 	ldrb	r5, [r0, #872]
  62749c:	e3550000 	cmp	r5, #0	; 0x0
  6274a0:	11a05000 	movne	r5, r0
  6274a4:	13a04000 	movne	r4, #0	; 0x0
  6274a8:	1a000003 	bne	6274bc <_ZN7Vehicle16persistCollisionEiPS_+0x38>
  6274ac:	e5d04369 	ldrb	r4, [r0, #873]
  6274b0:	e3540000 	cmp	r4, #0	; 0x0
  6274b4:	11a04000 	movne	r4, r0
  6274b8:	01a05004 	moveq	r5, r4
  6274bc:	e3520000 	cmp	r2, #0	; 0x0
  6274c0:	0a000089 	beq	6276ec <_ZN7Vehicle16persistCollisionEiPS_+0x268>
  6274c4:	e5d23368 	ldrb	r3, [r2, #872]
  6274c8:	e3530000 	cmp	r3, #0	; 0x0
  6274cc:	1a000099 	bne	627738 <_ZN7Vehicle16persistCollisionEiPS_+0x2b4>
  6274d0:	e5d23369 	ldrb	r3, [r2, #873]
  6274d4:	e3530000 	cmp	r3, #0	; 0x0
  6274d8:	1a00009a 	bne	627748 <_ZN7Vehicle16persistCollisionEiPS_+0x2c4>
  6274dc:	e3540000 	cmp	r4, #0	; 0x0
  6274e0:	13550000 	cmpne	r5, #0	; 0x0
  6274e4:	03a03000 	moveq	r3, #0	; 0x0
  6274e8:	13a03001 	movne	r3, #1	; 0x1
  6274ec:	e3530000 	cmp	r3, #0	; 0x0
  6274f0:	0a00007d 	beq	6276ec <_ZN7Vehicle16persistCollisionEiPS_+0x268>
  6274f4:	e5d43369 	ldrb	r3, [r4, #873]
  6274f8:	e3530000 	cmp	r3, #0	; 0x0
  6274fc:	0a00007a 	beq	6276ec <_ZN7Vehicle16persistCollisionEiPS_+0x268>
  627500:	e28d003c 	add	r0, sp, #60	; 0x3c
  627504:	e1a01004 	mov	r1, r4
  627508:	e5943000 	ldr	r3, [r4]
  62750c:	e1a0e00f 	mov	lr, pc
  627510:	e593f06c 	ldr	pc, [r3, #108]
  627514:	eddf7a95 	flds	s15, [pc, #596]
  627518:	ed9d7a10 	flds	s14, [sp, #64]
  62751c:	eddd6a0f 	flds	s13, [sp, #60]
  627520:	ee877a27 	fdivs	s14, s14, s15
  627524:	e1a00005 	mov	r0, r5
  627528:	eec67aa7 	fdivs	s15, s13, s15
  62752c:	ed8d7a15 	fsts	s14, [sp, #84]
  627530:	edcd7a14 	fsts	s15, [sp, #80]
  627534:	e5953000 	ldr	r3, [r5]
  627538:	e1a0e00f 	mov	lr, pc
  62753c:	e593f08c 	ldr	pc, [r3, #140]
  627540:	e5906078 	ldr	r6, [r0, #120]
  627544:	e3560000 	cmp	r6, #0	; 0x0
  627548:	01a09006 	moveq	r9, r6
  62754c:	0a000018 	beq	6275b4 <_ZN7Vehicle16persistCollisionEiPS_+0x130>
  627550:	e3a09000 	mov	r9, #0	; 0x0
  627554:	e28d7050 	add	r7, sp, #80	; 0x50
  627558:	ea000002 	b	627568 <_ZN7Vehicle16persistCollisionEiPS_+0xe4>
  62755c:	e596601c 	ldr	r6, [r6, #28]
  627560:	e3560000 	cmp	r6, #0	; 0x0
  627564:	0a000012 	beq	6275b4 <_ZN7Vehicle16persistCollisionEiPS_+0x130>
  627568:	e5d6303a 	ldrb	r3, [r6, #58]
  62756c:	e3530000 	cmp	r3, #0	; 0x0
  627570:	1afffff9 	bne	62755c <_ZN7Vehicle16persistCollisionEiPS_+0xd8>
  627574:	e5963024 	ldr	r3, [r6, #36]
  627578:	e1a02007 	mov	r2, r7
  62757c:	e5961020 	ldr	r1, [r6, #32]
  627580:	e1a00003 	mov	r0, r3
  627584:	e281100c 	add	r1, r1, #12	; 0xc
  627588:	e5933000 	ldr	r3, [r3]
  62758c:	e1a0e00f 	mov	lr, pc
  627590:	e593f00c 	ldr	pc, [r3, #12]
  627594:	e3500000 	cmp	r0, #0	; 0x0
  627598:	0affffef 	beq	62755c <_ZN7Vehicle16persistCollisionEiPS_+0xd8>
  62759c:	e5d431f0 	ldrb	r3, [r4, #496]
  6275a0:	e596601c 	ldr	r6, [r6, #28]
  6275a4:	e3530000 	cmp	r3, #0	; 0x0
  6275a8:	03a09001 	moveq	r9, #1	; 0x1
  6275ac:	e3560000 	cmp	r6, #0	; 0x0
  6275b0:	1affffec 	bne	627568 <_ZN7Vehicle16persistCollisionEiPS_+0xe4>
  6275b4:	e5943000 	ldr	r3, [r4]
  6275b8:	e1a00004 	mov	r0, r4
  6275bc:	e1a0e00f 	mov	lr, pc
  6275c0:	e593f08c 	ldr	pc, [r3, #140]
  6275c4:	e28db014 	add	fp, sp, #20	; 0x14
  6275c8:	e1a0c00b 	mov	ip, fp
  6275cc:	e280e00c 	add	lr, r0, #12	; 0xc
  6275d0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  6275d4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  6275d8:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  6275dc:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  6275e0:	e89e0003 	ldm	lr, {r0, r1}
  6275e4:	e88c0003 	stm	ip, {r0, r1}
  6275e8:	e1a00004 	mov	r0, r4
  6275ec:	e5943000 	ldr	r3, [r4]
  6275f0:	e1a0e00f 	mov	lr, pc
  6275f4:	e593f08c 	ldr	pc, [r3, #140]
  6275f8:	e59532dc 	ldr	r3, [r5, #732]
  6275fc:	e3530000 	cmp	r3, #0	; 0x0
  627600:	d3a01000 	movle	r1, #0	; 0x0
  627604:	e5903078 	ldr	r3, [r0, #120]
  627608:	e5938024 	ldr	r8, [r3, #36]
  62760c:	d58d1008 	strle	r1, [sp, #8]
  627610:	da000027 	ble	6276b4 <_ZN7Vehicle16persistCollisionEiPS_+0x230>
  627614:	e28d3048 	add	r3, sp, #72	; 0x48
  627618:	e58da00c 	str	sl, [sp, #12]
  62761c:	e1a0a003 	mov	sl, r3
  627620:	e3a07000 	mov	r7, #0	; 0x0
  627624:	ed9f8a52 	flds	s16, [pc, #328]
  627628:	e58d7008 	str	r7, [sp, #8]
  62762c:	e1a01007 	mov	r1, r7
  627630:	e1a00005 	mov	r0, r5
  627634:	eb000707 	bl	629258 <_ZN7Vehicle8getWheelEi>
  627638:	e1a0100b 	mov	r1, fp
  62763c:	e1a0200a 	mov	r2, sl
  627640:	edd07a04 	flds	s15, [r0, #16]
  627644:	ee277a88 	fmuls	s14, s15, s16
  627648:	edd07a03 	flds	s15, [r0, #12]
  62764c:	e1a06000 	mov	r6, r0
  627650:	e1a00008 	mov	r0, r8
  627654:	ee677a88 	fmuls	s15, s15, s16
  627658:	ed8d7a13 	fsts	s14, [sp, #76]
  62765c:	edcd7a12 	fsts	s15, [sp, #72]
  627660:	e5983000 	ldr	r3, [r8]
  627664:	e1a0e00f 	mov	lr, pc
  627668:	e593f00c 	ldr	pc, [r3, #12]
  62766c:	e2503000 	subs	r3, r0, #0	; 0x0
  627670:	e1a00004 	mov	r0, r4
  627674:	05c63048 	strbeq	r3, [r6, #72]
  627678:	0a000008 	beq	6276a0 <_ZN7Vehicle16persistCollisionEiPS_+0x21c>
  62767c:	e5d63048 	ldrb	r3, [r6, #72]
  627680:	e3a02001 	mov	r2, #1	; 0x1
  627684:	e3a01001 	mov	r1, #1	; 0x1
  627688:	e58d2008 	str	r2, [sp, #8]
  62768c:	e3530000 	cmp	r3, #0	; 0x0
  627690:	e5c61048 	strb	r1, [r6, #72]
  627694:	01a09002 	moveq	r9, r2
  627698:	eb0000bb 	bl	62798c <_ZNK7Vehicle14getCrushOffsetEv>
  62769c:	e586004c 	str	r0, [r6, #76]
  6276a0:	e59532dc 	ldr	r3, [r5, #732]
  6276a4:	e2877001 	add	r7, r7, #1	; 0x1
  6276a8:	e1570003 	cmp	r7, r3
  6276ac:	baffffde 	blt	62762c <_ZN7Vehicle16persistCollisionEiPS_+0x1a8>
  6276b0:	e59da00c 	ldr	sl, [sp, #12]
  6276b4:	e3590000 	cmp	r9, #0	; 0x0
  6276b8:	0a000002 	beq	6276c8 <_ZN7Vehicle16persistCollisionEiPS_+0x244>
  6276bc:	e5d431f0 	ldrb	r3, [r4, #496]
  6276c0:	e3530000 	cmp	r3, #0	; 0x0
  6276c4:	0a000023 	beq	627758 <_ZN7Vehicle16persistCollisionEiPS_+0x2d4>
  6276c8:	e59d2008 	ldr	r2, [sp, #8]
  6276cc:	e5c491f0 	strb	r9, [r4, #496]
  6276d0:	e3520000 	cmp	r2, #0	; 0x0
  6276d4:	1a000004 	bne	6276ec <_ZN7Vehicle16persistCollisionEiPS_+0x268>
  6276d8:	e5943374 	ldr	r3, [r4, #884]
  6276dc:	e3530000 	cmp	r3, #0	; 0x0
  6276e0:	15943518 	ldrne	r3, [r4, #1304]
  6276e4:	13c33101 	bicne	r3, r3, #1073741824	; 0x40000000
  6276e8:	15843518 	strne	r3, [r4, #1304]
  6276ec:	e5da2164 	ldrb	r2, [sl, #356]
  6276f0:	e3073abc 	movw	r3, #31420	; 0x7abc
  6276f4:	e59d1004 	ldr	r1, [sp, #4]
  6276f8:	e3403001 	movt	r3, #1	; 0x1
  6276fc:	e1812002 	orr	r2, r1, r2
  627700:	e5ca2164 	strb	r2, [sl, #356]
  627704:	e59f206c 	ldr	r2, [pc, #108]	; 627778 <_ZN7Vehicle16persistCollisionEiPS_+0x2f4>
  627708:	e79f2002 	ldr	r2, [pc, r2]
  62770c:	e5922000 	ldr	r2, [r2]
  627710:	e7923003 	ldr	r3, [r2, r3]
  627714:	e593301c 	ldr	r3, [r3, #28]
  627718:	e1a00003 	mov	r0, r3
  62771c:	e5933000 	ldr	r3, [r3]
  627720:	e1a0e00f 	mov	lr, pc
  627724:	e593f010 	ldr	pc, [r3, #16]
  627728:	e58a0168 	str	r0, [sl, #360]
  62772c:	e28dd05c 	add	sp, sp, #92	; 0x5c
  627730:	ecbd8b02 	vldmia	sp!, {d8}
  627734:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  627738:	e2543000 	subs	r3, r4, #0	; 0x0
  62773c:	13a03001 	movne	r3, #1	; 0x1
  627740:	e1a05002 	mov	r5, r2
  627744:	eaffff68 	b	6274ec <_ZN7Vehicle16persistCollisionEiPS_+0x68>
  627748:	e2553000 	subs	r3, r5, #0	; 0x0
  62774c:	13a03001 	movne	r3, #1	; 0x1
  627750:	e1a04002 	mov	r4, r2
  627754:	eaffff64 	b	6274ec <_ZN7Vehicle16persistCollisionEiPS_+0x68>
  627758:	e5943000 	ldr	r3, [r4]
  62775c:	e1a00004 	mov	r0, r4
  627760:	e1a0100a 	mov	r1, sl
  627764:	e1a0e00f 	mov	lr, pc
  627768:	e593f10c 	ldr	pc, [r3, #268]
  62776c:	eaffffd5 	b	6276c8 <_ZN7Vehicle16persistCollisionEiPS_+0x244>
  627770:	42c80000 	.word	0x42c80000
  627774:	3c23d70a 	.word	0x3c23d70a
  627778:	0086257c 	.word	0x0086257c
