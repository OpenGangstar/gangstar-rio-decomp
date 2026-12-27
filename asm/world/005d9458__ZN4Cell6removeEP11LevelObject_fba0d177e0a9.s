/* _ZN4Cell6removeEP11LevelObject
 * Cell::remove(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7136
 * Address: 0x005d9458  Size: 0x31c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Cell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7136
 * Status: analysis listing
 */

005d9458 <_ZN4Cell6removeEP11LevelObject>:
  5d9458:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5d945c:	e1a04000 	mov	r4, r0
  5d9460:	e5906004 	ldr	r6, [r0, #4]
  5d9464:	e24dd010 	sub	sp, sp, #16	; 0x10
  5d9468:	e5900000 	ldr	r0, [r0]
  5d946c:	e0605006 	rsb	r5, r0, r6
  5d9470:	e1b05145 	asrs	r5, r5, #2
  5d9474:	0a00000c 	beq	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d9478:	e5903000 	ldr	r3, [r0]
  5d947c:	e1530001 	cmp	r3, r1
  5d9480:	01a03000 	moveq	r3, r0
  5d9484:	0a00000a 	beq	5d94b4 <_ZN4Cell6removeEP11LevelObject+0x5c>
  5d9488:	e3a02000 	mov	r2, #0	; 0x0
  5d948c:	ea000002 	b	5d949c <_ZN4Cell6removeEP11LevelObject+0x44>
  5d9490:	e790c102 	ldr	ip, [r0, r2, lsl #2]
  5d9494:	e15c0001 	cmp	ip, r1
  5d9498:	0a000005 	beq	5d94b4 <_ZN4Cell6removeEP11LevelObject+0x5c>
  5d949c:	e2822001 	add	r2, r2, #1	; 0x1
  5d94a0:	e1520005 	cmp	r2, r5
  5d94a4:	e0803102 	add	r3, r0, r2, lsl #2
  5d94a8:	1afffff8 	bne	5d9490 <_ZN4Cell6removeEP11LevelObject+0x38>
  5d94ac:	e28dd010 	add	sp, sp, #16	; 0x10
  5d94b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d94b4:	e5162004 	ldr	r2, [r6, #-4]
  5d94b8:	e1a00004 	mov	r0, r4
  5d94bc:	e5832000 	str	r2, [r3]
  5d94c0:	ebface4f 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  5d94c4:	e2405001 	sub	r5, r0, #1	; 0x1
  5d94c8:	e1a00004 	mov	r0, r4
  5d94cc:	ebface4c 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  5d94d0:	e1550000 	cmp	r5, r0
  5d94d4:	35943000 	ldrcc	r3, [r4]
  5d94d8:	30835105 	addcc	r5, r3, r5, lsl #2
  5d94dc:	35845004 	strcc	r5, [r4, #4]
  5d94e0:	3afffff1 	bcc	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d94e4:	e1a00004 	mov	r0, r4
  5d94e8:	e5946004 	ldr	r6, [r4, #4]
  5d94ec:	ebface44 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  5d94f0:	e0555000 	subs	r5, r5, r0
  5d94f4:	0affffec 	beq	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d94f8:	e5943004 	ldr	r3, [r4, #4]
  5d94fc:	e5942008 	ldr	r2, [r4, #8]
  5d9500:	e58d600c 	str	r6, [sp, #12]
  5d9504:	e0632002 	rsb	r2, r3, r2
  5d9508:	e1550142 	cmp	r5, r2, asr #2
  5d950c:	8a00004e 	bhi	5d964c <_ZN4Cell6removeEP11LevelObject+0x1f4>
  5d9510:	e28d0010 	add	r0, sp, #16	; 0x10
  5d9514:	e28d100c 	add	r1, sp, #12	; 0xc
  5d9518:	e520300c 	str	r3, [r0, #-12]!
  5d951c:	eb001fa3 	bl	5e13b0 <_ZN9__gnu_cxxmiIPP11LevelObjectSt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  5d9520:	e5942004 	ldr	r2, [r4, #4]
  5d9524:	e1a0c002 	mov	ip, r2
  5d9528:	e1550000 	cmp	r5, r0
  5d952c:	2a00001d 	bcs	5d95a8 <_ZN4Cell6removeEP11LevelObject+0x150>
  5d9530:	e1a05105 	lsl	r5, r5, #2
  5d9534:	e0651002 	rsb	r1, r5, r2
  5d9538:	e1520001 	cmp	r2, r1
  5d953c:	0a00000c 	beq	5d9574 <_ZN4Cell6removeEP11LevelObject+0x11c>
  5d9540:	e281e004 	add	lr, r1, #4	; 0x4
  5d9544:	e3a03000 	mov	r3, #0	; 0x0
  5d9548:	e06ee002 	rsb	lr, lr, r2
  5d954c:	e3cee003 	bic	lr, lr, #3	; 0x3
  5d9550:	e28ee004 	add	lr, lr, #4	; 0x4
  5d9554:	e08c0003 	add	r0, ip, r3
  5d9558:	e3500000 	cmp	r0, #0	; 0x0
  5d955c:	17910003 	ldrne	r0, [r1, r3]
  5d9560:	178c0003 	strne	r0, [ip, r3]
  5d9564:	e2833004 	add	r3, r3, #4	; 0x4
  5d9568:	e153000e 	cmp	r3, lr
  5d956c:	1afffff8 	bne	5d9554 <_ZN4Cell6removeEP11LevelObject+0xfc>
  5d9570:	e594c004 	ldr	ip, [r4, #4]
  5d9574:	e08cc005 	add	ip, ip, r5
  5d9578:	e584c004 	str	ip, [r4, #4]
  5d957c:	e59d000c 	ldr	r0, [sp, #12]
  5d9580:	eb001f6b 	bl	5e1334 <_ZSt13copy_backwardIPP11LevelObjectS2_ET0_T_S4_S3_>
  5d9584:	e59d300c 	ldr	r3, [sp, #12]
  5d9588:	e0835005 	add	r5, r3, r5
  5d958c:	e1530005 	cmp	r3, r5
  5d9590:	0affffc5 	beq	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d9594:	e3a02000 	mov	r2, #0	; 0x0
  5d9598:	e4832004 	str	r2, [r3], #4
  5d959c:	e1550003 	cmp	r5, r3
  5d95a0:	1afffffc 	bne	5d9598 <_ZN4Cell6removeEP11LevelObject+0x140>
  5d95a4:	eaffffc0 	b	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d95a8:	e0555000 	subs	r5, r5, r0
  5d95ac:	0a000008 	beq	5d95d4 <_ZN4Cell6removeEP11LevelObject+0x17c>
  5d95b0:	e1a01005 	mov	r1, r5
  5d95b4:	e1a03002 	mov	r3, r2
  5d95b8:	e3a0c000 	mov	ip, #0	; 0x0
  5d95bc:	e3530000 	cmp	r3, #0	; 0x0
  5d95c0:	1583c000 	strne	ip, [r3]
  5d95c4:	e2511001 	subs	r1, r1, #1	; 0x1
  5d95c8:	e2833004 	add	r3, r3, #4	; 0x4
  5d95cc:	1afffffa 	bne	5d95bc <_ZN4Cell6removeEP11LevelObject+0x164>
  5d95d0:	e594c004 	ldr	ip, [r4, #4]
  5d95d4:	e59d100c 	ldr	r1, [sp, #12]
  5d95d8:	e08cc105 	add	ip, ip, r5, lsl #2
  5d95dc:	e584c004 	str	ip, [r4, #4]
  5d95e0:	e1520001 	cmp	r2, r1
  5d95e4:	0a00000e 	beq	5d9624 <_ZN4Cell6removeEP11LevelObject+0x1cc>
  5d95e8:	e2815004 	add	r5, r1, #4	; 0x4
  5d95ec:	e3a03000 	mov	r3, #0	; 0x0
  5d95f0:	e0652002 	rsb	r2, r5, r2
  5d95f4:	e3c25003 	bic	r5, r2, #3	; 0x3
  5d95f8:	e2855004 	add	r5, r5, #4	; 0x4
  5d95fc:	e08c2003 	add	r2, ip, r3
  5d9600:	e3520000 	cmp	r2, #0	; 0x0
  5d9604:	17912003 	ldrne	r2, [r1, r3]
  5d9608:	178c2003 	strne	r2, [ip, r3]
  5d960c:	e2833004 	add	r3, r3, #4	; 0x4
  5d9610:	e1530005 	cmp	r3, r5
  5d9614:	1afffff8 	bne	5d95fc <_ZN4Cell6removeEP11LevelObject+0x1a4>
  5d9618:	e0812003 	add	r2, r1, r3
  5d961c:	e594c004 	ldr	ip, [r4, #4]
  5d9620:	e59d100c 	ldr	r1, [sp, #12]
  5d9624:	e1510002 	cmp	r1, r2
  5d9628:	e08c0100 	add	r0, ip, r0, lsl #2
  5d962c:	e1a03001 	mov	r3, r1
  5d9630:	e5840004 	str	r0, [r4, #4]
  5d9634:	0affff9c 	beq	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d9638:	e3a01000 	mov	r1, #0	; 0x0
  5d963c:	e4831004 	str	r1, [r3], #4
  5d9640:	e1530002 	cmp	r3, r2
  5d9644:	1afffffc 	bne	5d963c <_ZN4Cell6removeEP11LevelObject+0x1e4>
  5d9648:	eaffff97 	b	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d964c:	e59f211c 	ldr	r2, [pc, #284]	; 5d9770 <_ZN4Cell6removeEP11LevelObject+0x318>
  5d9650:	e1a01005 	mov	r1, r5
  5d9654:	e1a00004 	mov	r0, r4
  5d9658:	e08f2002 	add	r2, pc, r2
  5d965c:	eb001f3e 	bl	5e135c <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  5d9660:	e5943000 	ldr	r3, [r4]
  5d9664:	e28d1008 	add	r1, sp, #8	; 0x8
  5d9668:	e58d3008 	str	r3, [sp, #8]
  5d966c:	e1a07000 	mov	r7, r0
  5d9670:	e28d000c 	add	r0, sp, #12	; 0xc
  5d9674:	eb001f4d 	bl	5e13b0 <_ZN9__gnu_cxxmiIPP11LevelObjectSt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  5d9678:	e3570000 	cmp	r7, #0	; 0x0
  5d967c:	01a06007 	moveq	r6, r7
  5d9680:	e1a08000 	mov	r8, r0
  5d9684:	1a000034 	bne	5d975c <_ZN4Cell6removeEP11LevelObject+0x304>
  5d9688:	e0868108 	add	r8, r6, r8, lsl #2
  5d968c:	e1a02005 	mov	r2, r5
  5d9690:	e3a03000 	mov	r3, #0	; 0x0
  5d9694:	e3580000 	cmp	r8, #0	; 0x0
  5d9698:	15883000 	strne	r3, [r8]
  5d969c:	e2522001 	subs	r2, r2, #1	; 0x1
  5d96a0:	e2888004 	add	r8, r8, #4	; 0x4
  5d96a4:	1afffffa 	bne	5d9694 <_ZN4Cell6removeEP11LevelObject+0x23c>
  5d96a8:	e5940000 	ldr	r0, [r4]
  5d96ac:	e59d100c 	ldr	r1, [sp, #12]
  5d96b0:	e1500001 	cmp	r0, r1
  5d96b4:	01a03006 	moveq	r3, r6
  5d96b8:	0a00000d 	beq	5d96f4 <_ZN4Cell6removeEP11LevelObject+0x29c>
  5d96bc:	e280c004 	add	ip, r0, #4	; 0x4
  5d96c0:	e1a03002 	mov	r3, r2
  5d96c4:	e06c1001 	rsb	r1, ip, r1
  5d96c8:	e3c11003 	bic	r1, r1, #3	; 0x3
  5d96cc:	e2811004 	add	r1, r1, #4	; 0x4
  5d96d0:	e0862003 	add	r2, r6, r3
  5d96d4:	e3520000 	cmp	r2, #0	; 0x0
  5d96d8:	17902003 	ldrne	r2, [r0, r3]
  5d96dc:	17862003 	strne	r2, [r6, r3]
  5d96e0:	e2833004 	add	r3, r3, #4	; 0x4
  5d96e4:	e1530001 	cmp	r3, r1
  5d96e8:	1afffff8 	bne	5d96d0 <_ZN4Cell6removeEP11LevelObject+0x278>
  5d96ec:	e59d100c 	ldr	r1, [sp, #12]
  5d96f0:	e0863003 	add	r3, r6, r3
  5d96f4:	e5942004 	ldr	r2, [r4, #4]
  5d96f8:	e0835105 	add	r5, r3, r5, lsl #2
  5d96fc:	e1510002 	cmp	r1, r2
  5d9700:	0a00000c 	beq	5d9738 <_ZN4Cell6removeEP11LevelObject+0x2e0>
  5d9704:	e2810004 	add	r0, r1, #4	; 0x4
  5d9708:	e3a03000 	mov	r3, #0	; 0x0
  5d970c:	e0602002 	rsb	r2, r0, r2
  5d9710:	e3c20003 	bic	r0, r2, #3	; 0x3
  5d9714:	e2800004 	add	r0, r0, #4	; 0x4
  5d9718:	e0852003 	add	r2, r5, r3
  5d971c:	e3520000 	cmp	r2, #0	; 0x0
  5d9720:	17912003 	ldrne	r2, [r1, r3]
  5d9724:	17852003 	strne	r2, [r5, r3]
  5d9728:	e2833004 	add	r3, r3, #4	; 0x4
  5d972c:	e1530000 	cmp	r3, r0
  5d9730:	1afffff8 	bne	5d9718 <_ZN4Cell6removeEP11LevelObject+0x2c0>
  5d9734:	e0855003 	add	r5, r5, r3
  5d9738:	e5940000 	ldr	r0, [r4]
  5d973c:	e3500000 	cmp	r0, #0	; 0x0
  5d9740:	0a000001 	beq	5d974c <_ZN4Cell6removeEP11LevelObject+0x2f4>
  5d9744:	e3a01000 	mov	r1, #0	; 0x0
  5d9748:	ebf6cb0c 	bl	38c380 <_Z10CustomFreePvi>
  5d974c:	e0867007 	add	r7, r6, r7
  5d9750:	e98400a0 	stmib	r4, {r5, r7}
  5d9754:	e5846000 	str	r6, [r4]
  5d9758:	eaffff53 	b	5d94ac <_ZN4Cell6removeEP11LevelObject+0x54>
  5d975c:	e1a07107 	lsl	r7, r7, #2
  5d9760:	e1a00007 	mov	r0, r7
  5d9764:	ebf6caff 	bl	38c368 <_Z11CustomAllocj>
  5d9768:	e1a06000 	mov	r6, r0
  5d976c:	eaffffc5 	b	5d9688 <_ZN4Cell6removeEP11LevelObject+0x230>
  5d9770:	006b6150 	.word	0x006b6150
