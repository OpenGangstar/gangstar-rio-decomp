/* _ZN7MenuMgr9LoadFlashEjP7SwfInfo
 * MenuMgr::LoadFlash(unsigned int, SwfInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16128
 * Address: 0x005ba714  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16128
 * Status: analysis listing
 */

005ba714 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo>:
  5ba714:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ba718:	e251a000 	subs	sl, r1, #0	; 0x0
  5ba71c:	e24dd014 	sub	sp, sp, #20	; 0x14
  5ba720:	e1a04000 	mov	r4, r0
  5ba724:	e1a08002 	mov	r8, r2
  5ba728:	0a000065 	beq	5ba8c4 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x1b0>
  5ba72c:	e59f91ec 	ldr	r9, [pc, #492]	; 5ba920 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x20c>
  5ba730:	e3a06000 	mov	r6, #0	; 0x0
  5ba734:	e1a05006 	mov	r5, r6
  5ba738:	e08f9009 	add	r9, pc, r9
  5ba73c:	ea00000b 	b	5ba770 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x5c>
  5ba740:	e3530000 	cmp	r3, #0	; 0x0
  5ba744:	15837000 	strne	r7, [r3]
  5ba748:	e594b0a4 	ldr	fp, [r4, #164]
  5ba74c:	e2866008 	add	r6, r6, #8	; 0x8
  5ba750:	159430a8 	ldrne	r3, [r4, #168]
  5ba754:	e2833004 	add	r3, r3, #4	; 0x4
  5ba758:	e58430a8 	str	r3, [r4, #168]
  5ba75c:	e79b0105 	ldr	r0, [fp, r5, lsl #2]
  5ba760:	e2855001 	add	r5, r5, #1	; 0x1
  5ba764:	ebfffc16 	bl	5b97c4 <_ZN9MenuFlash25RegisterFlushTextCallbackEv>
  5ba768:	e155000a 	cmp	r5, sl
  5ba76c:	0a000054 	beq	5ba8c4 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x1b0>
  5ba770:	e1a01009 	mov	r1, r9
  5ba774:	e3002273 	movw	r2, #627	; 0x273
  5ba778:	e3a03001 	mov	r3, #1	; 0x1
  5ba77c:	e3a00f46 	mov	r0, #280	; 0x118
  5ba780:	ebf746c9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ba784:	e1a03008 	mov	r3, r8
  5ba788:	e1a01004 	mov	r1, r4
  5ba78c:	e7b32006 	ldr	r2, [r3, r6]!
  5ba790:	e5933004 	ldr	r3, [r3, #4]
  5ba794:	e1a07000 	mov	r7, r0
  5ba798:	ebfffb5a 	bl	5b9508 <_ZN9MenuFlashC1ER7MenuMgrPKcS3_>
  5ba79c:	e59430a8 	ldr	r3, [r4, #168]
  5ba7a0:	e59420ac 	ldr	r2, [r4, #172]
  5ba7a4:	e1530002 	cmp	r3, r2
  5ba7a8:	1affffe4 	bne	5ba740 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x2c>
  5ba7ac:	e59400a4 	ldr	r0, [r4, #164]
  5ba7b0:	e0601003 	rsb	r1, r0, r3
  5ba7b4:	e1b01141 	asrs	r1, r1, #2
  5ba7b8:	03a0b001 	moveq	fp, #1	; 0x1
  5ba7bc:	0a00004e 	beq	5ba8fc <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x1e8>
  5ba7c0:	e1a0b081 	lsl	fp, r1, #1
  5ba7c4:	e15b0001 	cmp	fp, r1
  5ba7c8:	33e0c003 	mvncc	ip, #3	; 0x3
  5ba7cc:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  5ba7d0:	2a000049 	bcs	5ba8fc <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x1e8>
  5ba7d4:	e0601002 	rsb	r1, r0, r2
  5ba7d8:	e35b0000 	cmp	fp, #0	; 0x0
  5ba7dc:	e1a01141 	asr	r1, r1, #2
  5ba7e0:	1a000039 	bne	5ba8cc <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x1b8>
  5ba7e4:	e08b0101 	add	r0, fp, r1, lsl #2
  5ba7e8:	e3500000 	cmp	r0, #0	; 0x0
  5ba7ec:	178b7101 	strne	r7, [fp, r1, lsl #2]
  5ba7f0:	e59410a4 	ldr	r1, [r4, #164]
  5ba7f4:	e1520001 	cmp	r2, r1
  5ba7f8:	01a0200b 	moveq	r2, fp
  5ba7fc:	0a00000d 	beq	5ba838 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x124>
  5ba800:	e2810004 	add	r0, r1, #4	; 0x4
  5ba804:	e3a02000 	mov	r2, #0	; 0x0
  5ba808:	e0603003 	rsb	r3, r0, r3
  5ba80c:	e3c30003 	bic	r0, r3, #3	; 0x3
  5ba810:	e2800004 	add	r0, r0, #4	; 0x4
  5ba814:	e08b3002 	add	r3, fp, r2
  5ba818:	e3530000 	cmp	r3, #0	; 0x0
  5ba81c:	17913002 	ldrne	r3, [r1, r2]
  5ba820:	178b3002 	strne	r3, [fp, r2]
  5ba824:	e2822004 	add	r2, r2, #4	; 0x4
  5ba828:	e1520000 	cmp	r2, r0
  5ba82c:	1afffff8 	bne	5ba814 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x100>
  5ba830:	e0813002 	add	r3, r1, r2
  5ba834:	e08b2002 	add	r2, fp, r2
  5ba838:	e594e0a8 	ldr	lr, [r4, #168]
  5ba83c:	e2827004 	add	r7, r2, #4	; 0x4
  5ba840:	e15e0003 	cmp	lr, r3
  5ba844:	0a00000d 	beq	5ba880 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x16c>
  5ba848:	e1a01003 	mov	r1, r3
  5ba84c:	e1a02007 	mov	r2, r7
  5ba850:	e3520000 	cmp	r2, #0	; 0x0
  5ba854:	15910000 	ldrne	r0, [r1]
  5ba858:	e2811004 	add	r1, r1, #4	; 0x4
  5ba85c:	15820000 	strne	r0, [r2]
  5ba860:	e15e0001 	cmp	lr, r1
  5ba864:	e2822004 	add	r2, r2, #4	; 0x4
  5ba868:	1afffff8 	bne	5ba850 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x13c>
  5ba86c:	e2833004 	add	r3, r3, #4	; 0x4
  5ba870:	e063300e 	rsb	r3, r3, lr
  5ba874:	e3c33003 	bic	r3, r3, #3	; 0x3
  5ba878:	e2833004 	add	r3, r3, #4	; 0x4
  5ba87c:	e0877003 	add	r7, r7, r3
  5ba880:	e59400a4 	ldr	r0, [r4, #164]
  5ba884:	e3500000 	cmp	r0, #0	; 0x0
  5ba888:	0a000003 	beq	5ba89c <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x188>
  5ba88c:	e3a01000 	mov	r1, #0	; 0x0
  5ba890:	e58dc000 	str	ip, [sp]
  5ba894:	ebf746b9 	bl	38c380 <_Z10CustomFreePvi>
  5ba898:	e59dc000 	ldr	ip, [sp]
  5ba89c:	e58470a8 	str	r7, [r4, #168]
  5ba8a0:	e08bc00c 	add	ip, fp, ip
  5ba8a4:	e584b0a4 	str	fp, [r4, #164]
  5ba8a8:	e2866008 	add	r6, r6, #8	; 0x8
  5ba8ac:	e584c0ac 	str	ip, [r4, #172]
  5ba8b0:	e79b0105 	ldr	r0, [fp, r5, lsl #2]
  5ba8b4:	e2855001 	add	r5, r5, #1	; 0x1
  5ba8b8:	ebfffbc1 	bl	5b97c4 <_ZN9MenuFlash25RegisterFlushTextCallbackEv>
  5ba8bc:	e155000a 	cmp	r5, sl
  5ba8c0:	1affffaa 	bne	5ba770 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x5c>
  5ba8c4:	e28dd014 	add	sp, sp, #20	; 0x14
  5ba8c8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ba8cc:	e1a0000c 	mov	r0, ip
  5ba8d0:	e58d1004 	str	r1, [sp, #4]
  5ba8d4:	e58d200c 	str	r2, [sp, #12]
  5ba8d8:	e58d3008 	str	r3, [sp, #8]
  5ba8dc:	e58dc000 	str	ip, [sp]
  5ba8e0:	ebf746a0 	bl	38c368 <_Z11CustomAllocj>
  5ba8e4:	e59dc000 	ldr	ip, [sp]
  5ba8e8:	e59d3008 	ldr	r3, [sp, #8]
  5ba8ec:	e59d200c 	ldr	r2, [sp, #12]
  5ba8f0:	e59d1004 	ldr	r1, [sp, #4]
  5ba8f4:	e1a0b000 	mov	fp, r0
  5ba8f8:	eaffffb9 	b	5ba7e4 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0xd0>
  5ba8fc:	e3e01103 	mvn	r1, #-1073741824	; 0xc0000000
  5ba900:	e15b0001 	cmp	fp, r1
  5ba904:	21a0b001 	movcs	fp, r1
  5ba908:	e0601002 	rsb	r1, r0, r2
  5ba90c:	e35b0000 	cmp	fp, #0	; 0x0
  5ba910:	e1a0c10b 	lsl	ip, fp, #2
  5ba914:	e1a01141 	asr	r1, r1, #2
  5ba918:	0affffb1 	beq	5ba7e4 <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0xd0>
  5ba91c:	eaffffea 	b	5ba8cc <_ZN7MenuMgr9LoadFlashEjP7SwfInfo+0x1b8>
  5ba920:	00797080 	.word	0x00797080
