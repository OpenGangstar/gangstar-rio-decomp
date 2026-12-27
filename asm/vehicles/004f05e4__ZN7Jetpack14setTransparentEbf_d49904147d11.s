/* _ZN7Jetpack14setTransparentEbf
 * Jetpack::setTransparent(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 85
 * Address: 0x004f05e4  Size: 0x20c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 85
 * Status: analysis listing
 */

004f05e4 <_ZN7Jetpack14setTransparentEbf>:
  4f05e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f05e8:	ed2d8b02 	vstmdb	sp!, {d8}
  4f05ec:	e2515000 	subs	r5, r1, #0	; 0x0
  4f05f0:	ee082a10 	fmsr	s16, r2
  4f05f4:	e24dd010 	sub	sp, sp, #16	; 0x10
  4f05f8:	e1a04000 	mov	r4, r0
  4f05fc:	1a00003e 	bne	4f06fc <_ZN7Jetpack14setTransparentEbf+0x118>
  4f0600:	eeb78a00 	fconsts	s16, #112
  4f0604:	e59f81ac 	ldr	r8, [pc, #428]	; 4f07b8 <_ZN7Jetpack14setTransparentEbf+0x1d4>
  4f0608:	e08f8008 	add	r8, pc, r8
  4f060c:	e5d436c2 	ldrb	r3, [r4, #1730]
  4f0610:	e1530005 	cmp	r3, r5
  4f0614:	0a000020 	beq	4f069c <_ZN7Jetpack14setTransparentEbf+0xb8>
  4f0618:	e5947024 	ldr	r7, [r4, #36]
  4f061c:	ebfa83e9 	bl	3915c8 <_Z14GetVideoDriverv>
  4f0620:	e59f2194 	ldr	r2, [pc, #404]	; 4f07bc <_ZN7Jetpack14setTransparentEbf+0x1d8>
  4f0624:	e28d6008 	add	r6, sp, #8	; 0x8
  4f0628:	e1a01007 	mov	r1, r7
  4f062c:	e08f2002 	add	r2, pc, r2
  4f0630:	e1a03000 	mov	r3, r0
  4f0634:	e1a00006 	mov	r0, r6
  4f0638:	eb0b76c3 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4f063c:	e59d7008 	ldr	r7, [sp, #8]
  4f0640:	e3570000 	cmp	r7, #0	; 0x0
  4f0644:	0a000012 	beq	4f0694 <_ZN7Jetpack14setTransparentEbf+0xb0>
  4f0648:	e5970004 	ldr	r0, [r7, #4]
  4f064c:	e3500000 	cmp	r0, #0	; 0x0
  4f0650:	0a000044 	beq	4f0768 <_ZN7Jetpack14setTransparentEbf+0x184>
  4f0654:	e1a01008 	mov	r1, r8
  4f0658:	eb09769b 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4f065c:	e35000ff 	cmp	r0, #255	; 0xff
  4f0660:	e1a07000 	mov	r7, r0
  4f0664:	0a00000a 	beq	4f0694 <_ZN7Jetpack14setTransparentEbf+0xb0>
  4f0668:	e59f3150 	ldr	r3, [pc, #336]	; 4f07c0 <_ZN7Jetpack14setTransparentEbf+0x1dc>
  4f066c:	e79f3003 	ldr	r3, [pc, r3]
  4f0670:	e5933000 	ldr	r3, [r3]
  4f0674:	e5d33109 	ldrb	r3, [r3, #265]
  4f0678:	e3530000 	cmp	r3, #0	; 0x0
  4f067c:	e59d3008 	ldr	r3, [sp, #8]
  4f0680:	02807006 	addeq	r7, r0, #6	; 0x6
  4f0684:	06ef7077 	uxtbeq	r7, r7
  4f0688:	e3530000 	cmp	r3, #0	; 0x0
  4f068c:	0a00002a 	beq	4f073c <_ZN7Jetpack14setTransparentEbf+0x158>
  4f0690:	e5c37008 	strb	r7, [r3, #8]
  4f0694:	e1a00006 	mov	r0, r6
  4f0698:	ebfc10e1 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4f069c:	e59f1120 	ldr	r1, [pc, #288]	; 4f07c4 <_ZN7Jetpack14setTransparentEbf+0x1e0>
  4f06a0:	e28d6004 	add	r6, sp, #4	; 0x4
  4f06a4:	e5947024 	ldr	r7, [r4, #36]
  4f06a8:	e1a00006 	mov	r0, r6
  4f06ac:	e08f1001 	add	r1, pc, r1
  4f06b0:	e28d200c 	add	r2, sp, #12	; 0xc
  4f06b4:	ebfc1263 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4f06b8:	e1a01006 	mov	r1, r6
  4f06bc:	e1a00007 	mov	r0, r7
  4f06c0:	ee182a10 	fmrs	r2, s16
  4f06c4:	ebfae3fc 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4f06c8:	e59d6004 	ldr	r6, [sp, #4]
  4f06cc:	e59f30f4 	ldr	r3, [pc, #244]	; 4f07c8 <_ZN7Jetpack14setTransparentEbf+0x1e4>
  4f06d0:	e246600c 	sub	r6, r6, #12	; 0xc
  4f06d4:	e79f3003 	ldr	r3, [pc, r3]
  4f06d8:	e1560003 	cmp	r6, r3
  4f06dc:	1a00002b 	bne	4f0790 <_ZN7Jetpack14setTransparentEbf+0x1ac>
  4f06e0:	e1a00004 	mov	r0, r4
  4f06e4:	e1a01005 	mov	r1, r5
  4f06e8:	ee182a10 	fmrs	r2, s16
  4f06ec:	eb04d678 	bl	6260d4 <_ZN7Vehicle14setTransparentEbf>
  4f06f0:	e28dd010 	add	sp, sp, #16	; 0x10
  4f06f4:	ecbd8b02 	vldmia	sp!, {d8}
  4f06f8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f06fc:	eef77a00 	fconsts	s15, #112
  4f0700:	eeb48ae7 	fcmpes	s16, s15
  4f0704:	eef1fa10 	fmstat
  4f0708:	c59f80bc 	ldrgt	r8, [pc, #188]	; 4f07cc <_ZN7Jetpack14setTransparentEbf+0x1e8>
  4f070c:	ceb08a67 	fcpysgt	s16, s15
  4f0710:	c08f8008 	addgt	r8, pc, r8
  4f0714:	caffffbc 	bgt	4f060c <_ZN7Jetpack14setTransparentEbf+0x28>
  4f0718:	eeb58ac0 	fcmpezs	s16
  4f071c:	eef1fa10 	fmstat
  4f0720:	459f80a8 	ldrmi	r8, [pc, #168]	; 4f07d0 <_ZN7Jetpack14setTransparentEbf+0x1ec>
  4f0724:	4d9f8a22 	fldsmi	s16, [pc, #136]
  4f0728:	408f8008 	addmi	r8, pc, r8
  4f072c:	4affffb6 	bmi	4f060c <_ZN7Jetpack14setTransparentEbf+0x28>
  4f0730:	e59f809c 	ldr	r8, [pc, #156]	; 4f07d4 <_ZN7Jetpack14setTransparentEbf+0x1f0>
  4f0734:	e08f8008 	add	r8, pc, r8
  4f0738:	eaffffb3 	b	4f060c <_ZN7Jetpack14setTransparentEbf+0x28>
  4f073c:	e59f0094 	ldr	r0, [pc, #148]	; 4f07d8 <_ZN7Jetpack14setTransparentEbf+0x1f4>
  4f0740:	e3a010a6 	mov	r1, #166	; 0xa6
  4f0744:	e59f2090 	ldr	r2, [pc, #144]	; 4f07dc <_ZN7Jetpack14setTransparentEbf+0x1f8>
  4f0748:	e59f3090 	ldr	r3, [pc, #144]	; 4f07e0 <_ZN7Jetpack14setTransparentEbf+0x1fc>
  4f074c:	e08f0000 	add	r0, pc, r0
  4f0750:	e08f2002 	add	r2, pc, r2
  4f0754:	e08f3003 	add	r3, pc, r3
  4f0758:	ebfa0308 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f075c:	e59d3008 	ldr	r3, [sp, #8]
  4f0760:	e5c37008 	strb	r7, [r3, #8]
  4f0764:	eaffffca 	b	4f0694 <_ZN7Jetpack14setTransparentEbf+0xb0>
  4f0768:	e59f0074 	ldr	r0, [pc, #116]	; 4f07e4 <_ZN7Jetpack14setTransparentEbf+0x200>
  4f076c:	e3a010a6 	mov	r1, #166	; 0xa6
  4f0770:	e59f2070 	ldr	r2, [pc, #112]	; 4f07e8 <_ZN7Jetpack14setTransparentEbf+0x204>
  4f0774:	e59f3070 	ldr	r3, [pc, #112]	; 4f07ec <_ZN7Jetpack14setTransparentEbf+0x208>
  4f0778:	e08f0000 	add	r0, pc, r0
  4f077c:	e08f2002 	add	r2, pc, r2
  4f0780:	e08f3003 	add	r3, pc, r3
  4f0784:	ebfa02fd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f0788:	e5970004 	ldr	r0, [r7, #4]
  4f078c:	eaffffb0 	b	4f0654 <_ZN7Jetpack14setTransparentEbf+0x70>
  4f0790:	e2860008 	add	r0, r6, #8	; 0x8
  4f0794:	e3e01000 	mvn	r1, #0	; 0x0
  4f0798:	eb1e4dd0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4f079c:	e3500000 	cmp	r0, #0	; 0x0
  4f07a0:	caffffce 	bgt	4f06e0 <_ZN7Jetpack14setTransparentEbf+0xfc>
  4f07a4:	e1a00006 	mov	r0, r6
  4f07a8:	e3a01000 	mov	r1, #0	; 0x0
  4f07ac:	ebfa6ef3 	bl	38c380 <_Z10CustomFreePvi>
  4f07b0:	eaffffca 	b	4f06e0 <_ZN7Jetpack14setTransparentEbf+0xfc>
  4f07b4:	00000000 	.word	0x00000000
  4f07b8:	00852f58 	.word	0x00852f58
  4f07bc:	00852f14 	.word	0x00852f14
  4f07c0:	00996830 	.word	0x00996830
  4f07c4:	00852e94 	.word	0x00852e94
  4f07c8:	00998f88 	.word	0x00998f88
  4f07cc:	00852e44 	.word	0x00852e44
  4f07d0:	00852e2c 	.word	0x00852e2c
  4f07d4:	00852e20 	.word	0x00852e20
  4f07d8:	00839648 	.word	0x00839648
  4f07dc:	0085442c 	.word	0x0085442c
  4f07e0:	0083967c 	.word	0x0083967c
  4f07e4:	0083961c 	.word	0x0083961c
  4f07e8:	008544a8 	.word	0x008544a8
  4f07ec:	00839650 	.word	0x00839650
