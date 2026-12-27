/* _ZNK13SlideSelector6draw2dEv
 * SlideSelector::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24003
 * Address: 0x0043a644  Size: 0x344
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24003
 * Status: analysis listing
 */

0043a644 <_ZNK13SlideSelector6draw2dEv>:
  43a644:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43a648:	e24dd018 	sub	sp, sp, #24	; 0x18
  43a64c:	e5903000 	ldr	r3, [r0]
  43a650:	e1a04000 	mov	r4, r0
  43a654:	e1a0e00f 	mov	lr, pc
  43a658:	e593f018 	ldr	pc, [r3, #24]
  43a65c:	e59f531c 	ldr	r5, [pc, #796]	; 43a980 <_ZNK13SlideSelector6draw2dEv+0x33c>
  43a660:	e08f5005 	add	r5, pc, r5
  43a664:	e3500000 	cmp	r0, #0	; 0x0
  43a668:	1a000001 	bne	43a674 <_ZNK13SlideSelector6draw2dEv+0x30>
  43a66c:	e28dd018 	add	sp, sp, #24	; 0x18
  43a670:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43a674:	ebfd5969 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43a678:	eb0470a3 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43a67c:	e2506000 	subs	r6, r0, #0	; 0x0
  43a680:	1afffff9 	bne	43a66c <_ZNK13SlideSelector6draw2dEv+0x28>
  43a684:	e1a00004 	mov	r0, r4
  43a688:	ebffe010 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  43a68c:	e594002c 	ldr	r0, [r4, #44]
  43a690:	e5941030 	ldr	r1, [r4, #48]
  43a694:	e1a02006 	mov	r2, r6
  43a698:	e1a03006 	mov	r3, r6
  43a69c:	e58d6000 	str	r6, [sp]
  43a6a0:	eb06c4d7 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43a6a4:	ed947b1e 	vldr	d7, [r4, #120]
  43a6a8:	eeb57b40 	fcmpzd	d7
  43a6ac:	eef1fa10 	fmstat
  43a6b0:	0a000054 	beq	43a808 <_ZNK13SlideSelector6draw2dEv+0x1c4>
  43a6b4:	ed947a2e 	flds	s14, [r4, #184]
  43a6b8:	edd47a2c 	flds	s15, [r4, #176]
  43a6bc:	ee777a67 	fsubs	s15, s14, s15
  43a6c0:	eef57ac0 	fcmpezs	s15
  43a6c4:	eef1fa10 	fmstat
  43a6c8:	ca000081 	bgt	43a8d4 <_ZNK13SlideSelector6draw2dEv+0x290>
  43a6cc:	e59f62b0 	ldr	r6, [pc, #688]	; 43a984 <_ZNK13SlideSelector6draw2dEv+0x340>
  43a6d0:	e3e0c000 	mvn	ip, #0	; 0x0
  43a6d4:	e594e094 	ldr	lr, [r4, #148]
  43a6d8:	e3a07000 	mov	r7, #0	; 0x0
  43a6dc:	e5cdc016 	strb	ip, [sp, #22]
  43a6e0:	e28d8008 	add	r8, sp, #8	; 0x8
  43a6e4:	e7953006 	ldr	r3, [r5, r6]
  43a6e8:	e1e0e00e 	mvn	lr, lr
  43a6ec:	e58d7000 	str	r7, [sp]
  43a6f0:	e1a02007 	mov	r2, r7
  43a6f4:	e5cde017 	strb	lr, [sp, #23]
  43a6f8:	e5838000 	str	r8, [r3]
  43a6fc:	ed947b1e 	vldr	d7, [r4, #120]
  43a700:	e594002c 	ldr	r0, [r4, #44]
  43a704:	e594106c 	ldr	r1, [r4, #108]
  43a708:	eefd6bc7 	ftosizd	s13, d7
  43a70c:	e5cde00b 	strb	lr, [sp, #11]
  43a710:	e5cdc008 	strb	ip, [sp, #8]
  43a714:	e5cdc009 	strb	ip, [sp, #9]
  43a718:	e5cdc00a 	strb	ip, [sp, #10]
  43a71c:	e5cde00f 	strb	lr, [sp, #15]
  43a720:	e5cdc00c 	strb	ip, [sp, #12]
  43a724:	e5cdc00d 	strb	ip, [sp, #13]
  43a728:	ee163a90 	fmrs	r3, s13
  43a72c:	e5cdc00e 	strb	ip, [sp, #14]
  43a730:	e5cde013 	strb	lr, [sp, #19]
  43a734:	e5cdc010 	strb	ip, [sp, #16]
  43a738:	e5cdc011 	strb	ip, [sp, #17]
  43a73c:	e5cdc012 	strb	ip, [sp, #18]
  43a740:	e5cdc014 	strb	ip, [sp, #20]
  43a744:	e5cdc015 	strb	ip, [sp, #21]
  43a748:	e58d7004 	str	r7, [sp, #4]
  43a74c:	eb06c4cb 	bl	5eba80 <_ZNK7ASprite12PaintFModuleEiiiii>
  43a750:	ed947a2e 	flds	s14, [r4, #184]
  43a754:	edd47a2c 	flds	s15, [r4, #176]
  43a758:	ee777a67 	fsubs	s15, s14, s15
  43a75c:	eef57ac0 	fcmpezs	s15
  43a760:	eef1fa10 	fmstat
  43a764:	ca00002f 	bgt	43a828 <_ZNK13SlideSelector6draw2dEv+0x1e4>
  43a768:	e7953006 	ldr	r3, [r5, r6]
  43a76c:	e3a05000 	mov	r5, #0	; 0x0
  43a770:	e594e094 	ldr	lr, [r4, #148]
  43a774:	e1a02005 	mov	r2, r5
  43a778:	e58d5000 	str	r5, [sp]
  43a77c:	e3e0c000 	mvn	ip, #0	; 0x0
  43a780:	e5838000 	str	r8, [r3]
  43a784:	ed947b20 	vldr	d7, [r4, #128]
  43a788:	e594002c 	ldr	r0, [r4, #44]
  43a78c:	e5941070 	ldr	r1, [r4, #112]
  43a790:	eefd6bc7 	ftosizd	s13, d7
  43a794:	e5cde017 	strb	lr, [sp, #23]
  43a798:	e5cdc016 	strb	ip, [sp, #22]
  43a79c:	e5cde00b 	strb	lr, [sp, #11]
  43a7a0:	e5cdc008 	strb	ip, [sp, #8]
  43a7a4:	e5cdc009 	strb	ip, [sp, #9]
  43a7a8:	e5cdc00a 	strb	ip, [sp, #10]
  43a7ac:	e5cde00f 	strb	lr, [sp, #15]
  43a7b0:	ee163a90 	fmrs	r3, s13
  43a7b4:	e5cdc00c 	strb	ip, [sp, #12]
  43a7b8:	e5cdc00d 	strb	ip, [sp, #13]
  43a7bc:	e5cdc00e 	strb	ip, [sp, #14]
  43a7c0:	e5cde013 	strb	lr, [sp, #19]
  43a7c4:	e5cdc010 	strb	ip, [sp, #16]
  43a7c8:	e5cdc011 	strb	ip, [sp, #17]
  43a7cc:	e5cdc012 	strb	ip, [sp, #18]
  43a7d0:	e5cdc014 	strb	ip, [sp, #20]
  43a7d4:	e5cdc015 	strb	ip, [sp, #21]
  43a7d8:	e58d5004 	str	r5, [sp, #4]
  43a7dc:	eb06c4a7 	bl	5eba80 <_ZNK7ASprite12PaintFModuleEiiiii>
  43a7e0:	e594302c 	ldr	r3, [r4, #44]
  43a7e4:	e3a01000 	mov	r1, #0	; 0x0
  43a7e8:	e3e02000 	mvn	r2, #0	; 0x0
  43a7ec:	e1a00004 	mov	r0, r4
  43a7f0:	e5832034 	str	r2, [r3, #52]
  43a7f4:	e583102c 	str	r1, [r3, #44]
  43a7f8:	e5831028 	str	r1, [r3, #40]
  43a7fc:	e5832030 	str	r2, [r3, #48]
  43a800:	ebffe057 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  43a804:	eaffff98 	b	43a66c <_ZNK13SlideSelector6draw2dEv+0x28>
  43a808:	e594002c 	ldr	r0, [r4, #44]
  43a80c:	e1a02006 	mov	r2, r6
  43a810:	e594106c 	ldr	r1, [r4, #108]
  43a814:	e1a03006 	mov	r3, r6
  43a818:	e58d6000 	str	r6, [sp]
  43a81c:	e58d6004 	str	r6, [sp, #4]
  43a820:	eb06c496 	bl	5eba80 <_ZNK7ASprite12PaintFModuleEiiiii>
  43a824:	eaffffed 	b	43a7e0 <_ZNK13SlideSelector6draw2dEv+0x19c>
  43a828:	e5941070 	ldr	r1, [r4, #112]
  43a82c:	e594002c 	ldr	r0, [r4, #44]
  43a830:	eb06c271 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43a834:	e1a03000 	mov	r3, r0
  43a838:	e594002c 	ldr	r0, [r4, #44]
  43a83c:	e5d31015 	ldrb	r1, [r3, #21]
  43a840:	e5d33014 	ldrb	r3, [r3, #20]
  43a844:	e1831401 	orr	r1, r3, r1, lsl #8
  43a848:	e6bf1071 	sxth	r1, r1
  43a84c:	eb06c271 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43a850:	ed947a2c 	flds	s14, [r4, #176]
  43a854:	edd47a2d 	flds	s15, [r4, #180]
  43a858:	edd45a2e 	flds	s11, [r4, #184]
  43a85c:	edd43a2f 	flds	s7, [r4, #188]
  43a860:	ee755ac7 	fsubs	s11, s11, s14
  43a864:	ed944b20 	vldr	d4, [r4, #128]
  43a868:	eefd5ae5 	ftosizs	s11, s11
  43a86c:	e5d0c003 	ldrb	ip, [r0, #3]
  43a870:	e5d03002 	ldrb	r3, [r0, #2]
  43a874:	e5d01005 	ldrb	r1, [r0, #5]
  43a878:	e183c40c 	orr	ip, r3, ip, lsl #8
  43a87c:	e5d02004 	ldrb	r2, [r0, #4]
  43a880:	e594302c 	ldr	r3, [r4, #44]
  43a884:	edc35a0c 	fsts	s11, [r3, #48]
  43a888:	e6bfc07c 	sxth	ip, ip
  43a88c:	ee06ca10 	fmsr	s12, ip
  43a890:	eeb86ac6 	fsitos	s12, s12
  43a894:	e1822401 	orr	r2, r2, r1, lsl #8
  43a898:	e6bf2072 	sxth	r2, r2
  43a89c:	ee052a10 	fmsr	s10, r2
  43a8a0:	ee376a46 	fsubs	s12, s14, s12
  43a8a4:	eeb85ac5 	fsitos	s10, s10
  43a8a8:	ee337ae7 	fsubs	s14, s7, s15
  43a8ac:	eeb76ac6 	fcvtds	d6, s12
  43a8b0:	ee777ac5 	fsubs	s15, s15, s10
  43a8b4:	ee366b44 	fsubd	d6, d6, d4
  43a8b8:	eefd7ae7 	ftosizs	s15, s15
  43a8bc:	eebd7ac7 	ftosizs	s14, s14
  43a8c0:	edc37a0b 	fsts	s15, [r3, #44]
  43a8c4:	eefd7bc6 	ftosizd	s15, d6
  43a8c8:	ed837a0d 	fsts	s14, [r3, #52]
  43a8cc:	edc37a0a 	fsts	s15, [r3, #40]
  43a8d0:	eaffffa4 	b	43a768 <_ZNK13SlideSelector6draw2dEv+0x124>
  43a8d4:	e594106c 	ldr	r1, [r4, #108]
  43a8d8:	e594002c 	ldr	r0, [r4, #44]
  43a8dc:	eb06c246 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43a8e0:	e1a03000 	mov	r3, r0
  43a8e4:	e594002c 	ldr	r0, [r4, #44]
  43a8e8:	e5d31015 	ldrb	r1, [r3, #21]
  43a8ec:	e5d33014 	ldrb	r3, [r3, #20]
  43a8f0:	e1831401 	orr	r1, r3, r1, lsl #8
  43a8f4:	e6bf1071 	sxth	r1, r1
  43a8f8:	eb06c246 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43a8fc:	ed947a2c 	flds	s14, [r4, #176]
  43a900:	edd47a2d 	flds	s15, [r4, #180]
  43a904:	edd45a2e 	flds	s11, [r4, #184]
  43a908:	edd43a2f 	flds	s7, [r4, #188]
  43a90c:	ee755ac7 	fsubs	s11, s11, s14
  43a910:	ed944b1e 	vldr	d4, [r4, #120]
  43a914:	eefd5ae5 	ftosizs	s11, s11
  43a918:	e5d0c003 	ldrb	ip, [r0, #3]
  43a91c:	e5d03002 	ldrb	r3, [r0, #2]
  43a920:	e5d01005 	ldrb	r1, [r0, #5]
  43a924:	e183c40c 	orr	ip, r3, ip, lsl #8
  43a928:	e5d02004 	ldrb	r2, [r0, #4]
  43a92c:	e594302c 	ldr	r3, [r4, #44]
  43a930:	edc35a0c 	fsts	s11, [r3, #48]
  43a934:	e6bfc07c 	sxth	ip, ip
  43a938:	ee06ca10 	fmsr	s12, ip
  43a93c:	eeb86ac6 	fsitos	s12, s12
  43a940:	e1822401 	orr	r2, r2, r1, lsl #8
  43a944:	e6bf2072 	sxth	r2, r2
  43a948:	ee052a10 	fmsr	s10, r2
  43a94c:	ee376a46 	fsubs	s12, s14, s12
  43a950:	eeb85ac5 	fsitos	s10, s10
  43a954:	ee337ae7 	fsubs	s14, s7, s15
  43a958:	eeb76ac6 	fcvtds	d6, s12
  43a95c:	ee777ac5 	fsubs	s15, s15, s10
  43a960:	ee366b44 	fsubd	d6, d6, d4
  43a964:	eefd7ae7 	ftosizs	s15, s15
  43a968:	eebd7ac7 	ftosizs	s14, s14
  43a96c:	edc37a0b 	fsts	s15, [r3, #44]
  43a970:	eefd7bc6 	ftosizd	s15, d6
  43a974:	ed837a0d 	fsts	s14, [r3, #52]
  43a978:	edc37a0a 	fsts	s15, [r3, #40]
  43a97c:	eaffff52 	b	43a6cc <_ZNK13SlideSelector6draw2dEv+0x88>
  43a980:	00a4ae44 	.word	0x00a4ae44
  43a984:	000020a0 	.word	0x000020a0
