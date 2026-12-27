/* _ZN10PhysicMeshC1ERKS_
 * PhysicMesh::PhysicMesh(PhysicMesh const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14643
 * Address: 0x003d9484  Size: 0x324
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14643
 * Status: analysis listing
 */

003d9484 <_ZN10PhysicMeshC1ERKS_>:
  3d9484:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d9488:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3d948c:	e1a0b000 	mov	fp, r0
  3d9490:	e3063db7 	movw	r3, #28087	; 0x6db7
  3d9494:	e58d1000 	str	r1, [sp]
  3d9498:	e34b36db 	movt	r3, #46811	; 0xb6db
  3d949c:	e8910003 	ldm	r1, {r0, r1}
  3d94a0:	e3a02000 	mov	r2, #0	; 0x0
  3d94a4:	e88b0003 	stm	fp, {r0, r1}
  3d94a8:	e59d0000 	ldr	r0, [sp]
  3d94ac:	e590500c 	ldr	r5, [r0, #12]
  3d94b0:	e5901008 	ldr	r1, [r0, #8]
  3d94b4:	e58b2010 	str	r2, [fp, #16]
  3d94b8:	e0615005 	rsb	r5, r1, r5
  3d94bc:	e58b2008 	str	r2, [fp, #8]
  3d94c0:	e58b200c 	str	r2, [fp, #12]
  3d94c4:	e1a05145 	asr	r5, r5, #2
  3d94c8:	e0050593 	mul	r5, r3, r5
  3d94cc:	e1550002 	cmp	r5, r2
  3d94d0:	01a04005 	moveq	r4, r5
  3d94d4:	1a0000a7 	bne	3d9778 <_ZN10PhysicMeshC1ERKS_+0x2f4>
  3d94d8:	e58b4008 	str	r4, [fp, #8]
  3d94dc:	e0845005 	add	r5, r4, r5
  3d94e0:	e58b400c 	str	r4, [fp, #12]
  3d94e4:	e58b5010 	str	r5, [fp, #16]
  3d94e8:	e59d1000 	ldr	r1, [sp]
  3d94ec:	e5915008 	ldr	r5, [r1, #8]
  3d94f0:	e591300c 	ldr	r3, [r1, #12]
  3d94f4:	e1550003 	cmp	r5, r3
  3d94f8:	0a000060 	beq	3d9680 <_ZN10PhysicMeshC1ERKS_+0x1fc>
  3d94fc:	e58db004 	str	fp, [sp, #4]
  3d9500:	e3a06000 	mov	r6, #0	; 0x0
  3d9504:	e1a0b003 	mov	fp, r3
  3d9508:	e3540000 	cmp	r4, #0	; 0x0
  3d950c:	0a000056 	beq	3d966c <_ZN10PhysicMeshC1ERKS_+0x1e8>
  3d9510:	e8950108 	ldm	r5, {r3, r8}
  3d9514:	e5846000 	str	r6, [r4]
  3d9518:	e0638008 	rsb	r8, r3, r8
  3d951c:	e5846004 	str	r6, [r4, #4]
  3d9520:	e5846008 	str	r6, [r4, #8]
  3d9524:	e1b082c8 	asrs	r8, r8, #5
  3d9528:	01a08006 	moveq	r8, r6
  3d952c:	01a07006 	moveq	r7, r6
  3d9530:	1a00008b 	bne	3d9764 <_ZN10PhysicMeshC1ERKS_+0x2e0>
  3d9534:	e5847000 	str	r7, [r4]
  3d9538:	e0878008 	add	r8, r7, r8
  3d953c:	e9840180 	stmib	r4, {r7, r8}
  3d9540:	e8951100 	ldm	r5, {r8, ip}
  3d9544:	e158000c 	cmp	r8, ip
  3d9548:	0a000024 	beq	3d95e0 <_ZN10PhysicMeshC1ERKS_+0x15c>
  3d954c:	e1a02008 	mov	r2, r8
  3d9550:	e1a03007 	mov	r3, r7
  3d9554:	e1a09008 	mov	r9, r8
  3d9558:	e3530000 	cmp	r3, #0	; 0x0
  3d955c:	e1a00002 	mov	r0, r2
  3d9560:	e1a01003 	mov	r1, r3
  3d9564:	e282800c 	add	r8, r2, #12	; 0xc
  3d9568:	0a000012 	beq	3d95b8 <_ZN10PhysicMeshC1ERKS_+0x134>
  3d956c:	e490a004 	ldr	sl, [r0], #4
  3d9570:	e481a004 	str	sl, [r1], #4
  3d9574:	e592a004 	ldr	sl, [r2, #4]
  3d9578:	e583a004 	str	sl, [r3, #4]
  3d957c:	e5900004 	ldr	r0, [r0, #4]
  3d9580:	e5810004 	str	r0, [r1, #4]
  3d9584:	e8980003 	ldm	r8, {r0, r1}
  3d9588:	e583000c 	str	r0, [r3, #12]
  3d958c:	e1c311b0 	strh	r1, [r3, #16]
  3d9590:	e5d21012 	ldrb	r1, [r2, #18]
  3d9594:	e5c31012 	strb	r1, [r3, #18]
  3d9598:	e5d21013 	ldrb	r1, [r2, #19]
  3d959c:	e5c31013 	strb	r1, [r3, #19]
  3d95a0:	e5921014 	ldr	r1, [r2, #20]
  3d95a4:	e5831014 	str	r1, [r3, #20]
  3d95a8:	e5921018 	ldr	r1, [r2, #24]
  3d95ac:	e5831018 	str	r1, [r3, #24]
  3d95b0:	e1d201bc 	ldrh	r0, [r2, #28]
  3d95b4:	e1c301bc 	strh	r0, [r3, #28]
  3d95b8:	e2822020 	add	r2, r2, #32	; 0x20
  3d95bc:	e2833020 	add	r3, r3, #32	; 0x20
  3d95c0:	e15c0002 	cmp	ip, r2
  3d95c4:	1affffe3 	bne	3d9558 <_ZN10PhysicMeshC1ERKS_+0xd4>
  3d95c8:	e2893020 	add	r3, r9, #32	; 0x20
  3d95cc:	e1a08009 	mov	r8, r9
  3d95d0:	e063300c 	rsb	r3, r3, ip
  3d95d4:	e3c3301f 	bic	r3, r3, #31	; 0x1f
  3d95d8:	e2833020 	add	r3, r3, #32	; 0x20
  3d95dc:	e0877003 	add	r7, r7, r3
  3d95e0:	e5847004 	str	r7, [r4, #4]
  3d95e4:	e5957010 	ldr	r7, [r5, #16]
  3d95e8:	e595300c 	ldr	r3, [r5, #12]
  3d95ec:	e584600c 	str	r6, [r4, #12]
  3d95f0:	e0637007 	rsb	r7, r3, r7
  3d95f4:	e5846010 	str	r6, [r4, #16]
  3d95f8:	e5846014 	str	r6, [r4, #20]
  3d95fc:	e1b070c7 	asrs	r7, r7, #1
  3d9600:	01a07006 	moveq	r7, r6
  3d9604:	01a00006 	moveq	r0, r6
  3d9608:	1a000051 	bne	3d9754 <_ZN10PhysicMeshC1ERKS_+0x2d0>
  3d960c:	e584000c 	str	r0, [r4, #12]
  3d9610:	e0807007 	add	r7, r0, r7
  3d9614:	e5840010 	str	r0, [r4, #16]
  3d9618:	e5847014 	str	r7, [r4, #20]
  3d961c:	e595100c 	ldr	r1, [r5, #12]
  3d9620:	e5952010 	ldr	r2, [r5, #16]
  3d9624:	e1510002 	cmp	r1, r2
  3d9628:	0a00000c 	beq	3d9660 <_ZN10PhysicMeshC1ERKS_+0x1dc>
  3d962c:	e281c002 	add	ip, r1, #2	; 0x2
  3d9630:	e3a03000 	mov	r3, #0	; 0x0
  3d9634:	e06cc002 	rsb	ip, ip, r2
  3d9638:	e3ccc001 	bic	ip, ip, #1	; 0x1
  3d963c:	e28cc002 	add	ip, ip, #2	; 0x2
  3d9640:	e0802003 	add	r2, r0, r3
  3d9644:	e3520000 	cmp	r2, #0	; 0x0
  3d9648:	119120b3 	ldrhne	r2, [r1, r3]
  3d964c:	118020b3 	strhne	r2, [r0, r3]
  3d9650:	e2833002 	add	r3, r3, #2	; 0x2
  3d9654:	e153000c 	cmp	r3, ip
  3d9658:	1afffff8 	bne	3d9640 <_ZN10PhysicMeshC1ERKS_+0x1bc>
  3d965c:	e0800003 	add	r0, r0, r3
  3d9660:	e5840010 	str	r0, [r4, #16]
  3d9664:	e5d53018 	ldrb	r3, [r5, #24]
  3d9668:	e5c43018 	strb	r3, [r4, #24]
  3d966c:	e285501c 	add	r5, r5, #28	; 0x1c
  3d9670:	e284401c 	add	r4, r4, #28	; 0x1c
  3d9674:	e15b0005 	cmp	fp, r5
  3d9678:	1affffa2 	bne	3d9508 <_ZN10PhysicMeshC1ERKS_+0x84>
  3d967c:	e59db004 	ldr	fp, [sp, #4]
  3d9680:	e58b400c 	str	r4, [fp, #12]
  3d9684:	e3a02000 	mov	r2, #0	; 0x0
  3d9688:	e59d3000 	ldr	r3, [sp]
  3d968c:	e5931018 	ldr	r1, [r3, #24]
  3d9690:	e5933014 	ldr	r3, [r3, #20]
  3d9694:	e58b201c 	str	r2, [fp, #28]
  3d9698:	e0633001 	rsb	r3, r3, r1
  3d969c:	e58b2014 	str	r2, [fp, #20]
  3d96a0:	e58b2018 	str	r2, [fp, #24]
  3d96a4:	e1a030c3 	asr	r3, r3, #1
  3d96a8:	e0832103 	add	r2, r3, r3, lsl #2
  3d96ac:	e0822202 	add	r2, r2, r2, lsl #4
  3d96b0:	e0822402 	add	r2, r2, r2, lsl #8
  3d96b4:	e0822802 	add	r2, r2, r2, lsl #16
  3d96b8:	e0934082 	adds	r4, r3, r2, lsl #1
  3d96bc:	01a05004 	moveq	r5, r4
  3d96c0:	1a000032 	bne	3d9790 <_ZN10PhysicMeshC1ERKS_+0x30c>
  3d96c4:	e58b5014 	str	r5, [fp, #20]
  3d96c8:	e0854004 	add	r4, r5, r4
  3d96cc:	e58b5018 	str	r5, [fp, #24]
  3d96d0:	e58b401c 	str	r4, [fp, #28]
  3d96d4:	e59dc000 	ldr	ip, [sp]
  3d96d8:	e59c6014 	ldr	r6, [ip, #20]
  3d96dc:	e59c2018 	ldr	r2, [ip, #24]
  3d96e0:	e1560002 	cmp	r6, r2
  3d96e4:	0a000013 	beq	3d9738 <_ZN10PhysicMeshC1ERKS_+0x2b4>
  3d96e8:	e2861006 	add	r1, r6, #6	; 0x6
  3d96ec:	e30a3aab 	movw	r3, #43691	; 0xaaab
  3d96f0:	e0612002 	rsb	r2, r1, r2
  3d96f4:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  3d96f8:	e3a04000 	mov	r4, #0	; 0x0
  3d96fc:	e1a020a2 	lsr	r2, r2, #1
  3d9700:	e0030293 	mul	r3, r3, r2
  3d9704:	e3c37102 	bic	r7, r3, #-2147483648	; 0x80000000
  3d9708:	e2877001 	add	r7, r7, #1	; 0x1
  3d970c:	e0877087 	add	r7, r7, r7, lsl #1
  3d9710:	e1a07087 	lsl	r7, r7, #1
  3d9714:	e0950004 	adds	r0, r5, r4
  3d9718:	e3a02006 	mov	r2, #6	; 0x6
  3d971c:	e0861004 	add	r1, r6, r4
  3d9720:	e0844002 	add	r4, r4, r2
  3d9724:	0a000000 	beq	3d972c <_ZN10PhysicMeshC1ERKS_+0x2a8>
  3d9728:	ebfe5e21 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3d972c:	e1540007 	cmp	r4, r7
  3d9730:	1afffff7 	bne	3d9714 <_ZN10PhysicMeshC1ERKS_+0x290>
  3d9734:	e0855004 	add	r5, r5, r4
  3d9738:	e58b5018 	str	r5, [fp, #24]
  3d973c:	e1a0000b 	mov	r0, fp
  3d9740:	e59d1000 	ldr	r1, [sp]
  3d9744:	e5913020 	ldr	r3, [r1, #32]
  3d9748:	e58b3020 	str	r3, [fp, #32]
  3d974c:	e28dd00c 	add	sp, sp, #12	; 0xc
  3d9750:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d9754:	e1a07087 	lsl	r7, r7, #1
  3d9758:	e1a00007 	mov	r0, r7
  3d975c:	ebfecb01 	bl	38c368 <_Z11CustomAllocj>
  3d9760:	eaffffa9 	b	3d960c <_ZN10PhysicMeshC1ERKS_+0x188>
  3d9764:	e1a08288 	lsl	r8, r8, #5
  3d9768:	e1a00008 	mov	r0, r8
  3d976c:	ebfecafd 	bl	38c368 <_Z11CustomAllocj>
  3d9770:	e1a07000 	mov	r7, r0
  3d9774:	eaffff6e 	b	3d9534 <_ZN10PhysicMeshC1ERKS_+0xb0>
  3d9778:	e1a03285 	lsl	r3, r5, #5
  3d977c:	e0435105 	sub	r5, r3, r5, lsl #2
  3d9780:	e1a00005 	mov	r0, r5
  3d9784:	ebfecaf7 	bl	38c368 <_Z11CustomAllocj>
  3d9788:	e1a04000 	mov	r4, r0
  3d978c:	eaffff51 	b	3d94d8 <_ZN10PhysicMeshC1ERKS_+0x54>
  3d9790:	e0844084 	add	r4, r4, r4, lsl #1
  3d9794:	e1a04084 	lsl	r4, r4, #1
  3d9798:	e1a00004 	mov	r0, r4
  3d979c:	ebfecaf1 	bl	38c368 <_Z11CustomAllocj>
  3d97a0:	e1a05000 	mov	r5, r0
  3d97a4:	eaffffc6 	b	3d96c4 <_ZN10PhysicMeshC1ERKS_+0x240>
