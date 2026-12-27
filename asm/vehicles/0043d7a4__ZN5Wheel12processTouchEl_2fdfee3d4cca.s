/* _ZN5Wheel12processTouchEl
 * Wheel::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13149
 * Address: 0x0043d7a4  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13149
 * Status: analysis listing
 */

0043d7a4 <_ZN5Wheel12processTouchEl>:
  43d7a4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43d7a8:	ed2d8b02 	vstmdb	sp!, {d8}
  43d7ac:	e5903024 	ldr	r3, [r0, #36]
  43d7b0:	e59f514c 	ldr	r5, [pc, #332]	; 43d904 <_ZN5Wheel12processTouchEl+0x160>
  43d7b4:	e24dd010 	sub	sp, sp, #16	; 0x10
  43d7b8:	e3130001 	tst	r3, #1	; 0x1
  43d7bc:	e1a04000 	mov	r4, r0
  43d7c0:	e08f5005 	add	r5, pc, r5
  43d7c4:	e1a07001 	mov	r7, r1
  43d7c8:	0a000036 	beq	43d8a8 <_ZN5Wheel12processTouchEl+0x104>
  43d7cc:	e59f3134 	ldr	r3, [pc, #308]	; 43d908 <_ZN5Wheel12processTouchEl+0x164>
  43d7d0:	e7953003 	ldr	r3, [r5, r3]
  43d7d4:	e5936000 	ldr	r6, [r3]
  43d7d8:	e1a00006 	mov	r0, r6
  43d7dc:	e5963000 	ldr	r3, [r6]
  43d7e0:	e1a0e00f 	mov	lr, pc
  43d7e4:	e593f03c 	ldr	pc, [r3, #60]
  43d7e8:	e2508000 	subs	r8, r0, #0	; 0x0
  43d7ec:	0a00003f 	beq	43d8f0 <_ZN5Wheel12processTouchEl+0x14c>
  43d7f0:	e1a00006 	mov	r0, r6
  43d7f4:	e1a01007 	mov	r1, r7
  43d7f8:	e5963000 	ldr	r3, [r6]
  43d7fc:	e1a0e00f 	mov	lr, pc
  43d800:	e593f044 	ldr	pc, [r3, #68]
  43d804:	e3500000 	cmp	r0, #0	; 0x0
  43d808:	0a00002c 	beq	43d8c0 <_ZN5Wheel12processTouchEl+0x11c>
  43d80c:	e1d820f0 	ldrsh	r2, [r8]
  43d810:	e1d030f0 	ldrsh	r3, [r0]
  43d814:	e0633002 	rsb	r3, r3, r2
  43d818:	e3530000 	cmp	r3, #0	; 0x0
  43d81c:	0a000027 	beq	43d8c0 <_ZN5Wheel12processTouchEl+0x11c>
  43d820:	d2633000 	rsble	r3, r3, #0	; 0x0
  43d824:	edd47a1e 	flds	s15, [r4, #120]
  43d828:	ee063a90 	fmsr	s13, r3
  43d82c:	eef87a67 	fuitos	s15, s15
  43d830:	c3a02001 	movgt	r2, #1	; 0x1
  43d834:	d3a02000 	movle	r2, #0	; 0x0
  43d838:	e5c42068 	strb	r2, [r4, #104]
  43d83c:	eeb87ae6 	fsitos	s14, s13
  43d840:	ee878a27 	fdivs	s16, s14, s15
  43d844:	ebfd4c70 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  43d848:	edd07a18 	flds	s15, [r0, #96]
  43d84c:	ee687a27 	fmuls	s15, s16, s15
  43d850:	eeb77a00 	fconsts	s14, #112
  43d854:	edc47a1b 	fsts	s15, [r4, #108]
  43d858:	eef47ac7 	fcmpes	s15, s14
  43d85c:	eef1fa10 	fmstat
  43d860:	cd847a1b 	fstsgt	s14, [r4, #108]
  43d864:	ebfd4c90 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43d868:	e59f309c 	ldr	r3, [pc, #156]	; 43d90c <_ZN5Wheel12processTouchEl+0x168>
  43d86c:	e5d42068 	ldrb	r2, [r4, #104]
  43d870:	e1a0100d 	mov	r1, sp
  43d874:	edd47a1b 	flds	s15, [r4, #108]
  43d878:	edcd7a03 	fsts	s15, [sp, #12]
  43d87c:	e7953003 	ldr	r3, [r5, r3]
  43d880:	e5cd2008 	strb	r2, [sp, #8]
  43d884:	e3a0200e 	mov	r2, #14	; 0xe
  43d888:	e2833008 	add	r3, r3, #8	; 0x8
  43d88c:	e58d2004 	str	r2, [sp, #4]
  43d890:	e58d3000 	str	r3, [sp]
  43d894:	eb062d87 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43d898:	e59f3070 	ldr	r3, [pc, #112]	; 43d910 <_ZN5Wheel12processTouchEl+0x16c>
  43d89c:	e7953003 	ldr	r3, [r5, r3]
  43d8a0:	e2833008 	add	r3, r3, #8	; 0x8
  43d8a4:	e58d3000 	str	r3, [sp]
  43d8a8:	e5943000 	ldr	r3, [r4]
  43d8ac:	e1a00004 	mov	r0, r4
  43d8b0:	e1a0e00f 	mov	lr, pc
  43d8b4:	e593f018 	ldr	pc, [r3, #24]
  43d8b8:	e3500000 	cmp	r0, #0	; 0x0
  43d8bc:	1a000002 	bne	43d8cc <_ZN5Wheel12processTouchEl+0x128>
  43d8c0:	e28dd010 	add	sp, sp, #16	; 0x10
  43d8c4:	ecbd8b02 	vldmia	sp!, {d8}
  43d8c8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43d8cc:	e5943000 	ldr	r3, [r4]
  43d8d0:	e1a00004 	mov	r0, r4
  43d8d4:	e1a0e00f 	mov	lr, pc
  43d8d8:	e593f020 	ldr	pc, [r3, #32]
  43d8dc:	e3500000 	cmp	r0, #0	; 0x0
  43d8e0:	05943024 	ldreq	r3, [r4, #36]
  43d8e4:	03833002 	orreq	r3, r3, #2	; 0x2
  43d8e8:	05843024 	streq	r3, [r4, #36]
  43d8ec:	eafffff3 	b	43d8c0 <_ZN5Wheel12processTouchEl+0x11c>
  43d8f0:	e59f001c 	ldr	r0, [pc, #28]	; 43d914 <_ZN5Wheel12processTouchEl+0x170>
  43d8f4:	e1a01007 	mov	r1, r7
  43d8f8:	e08f0000 	add	r0, pc, r0
  43d8fc:	eb131d81 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  43d900:	eaffffee 	b	43d8c0 <_ZN5Wheel12processTouchEl+0x11c>
  43d904:	00a47ce4 	.word	0x00a47ce4
  43d908:	00000654 	.word	0x00000654
  43d90c:	00003e98 	.word	0x00003e98
  43d910:	00000b74 	.word	0x00000b74
  43d914:	008f8e40 	.word	0x008f8e40
