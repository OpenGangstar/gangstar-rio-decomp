/* _ZN11AnalogStick12processTouchEl
 * AnalogStick::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4842
 * Address: 0x004275cc  Size: 0x518
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4842
 * Status: analysis listing
 */

004275cc <_ZN11AnalogStick12processTouchEl>:
  4275cc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4275d0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4275d4:	e59f535c 	ldr	r5, [pc, #860]	; 427938 <_ZN11AnalogStick12processTouchEl+0x36c>
  4275d8:	eddf7ad1 	flds	s15, [pc, #836]
  4275dc:	e59f3358 	ldr	r3, [pc, #856]	; 42793c <_ZN11AnalogStick12processTouchEl+0x370>
  4275e0:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4275e4:	e08f5005 	add	r5, pc, r5
  4275e8:	e1a04000 	mov	r4, r0
  4275ec:	e1a06001 	mov	r6, r1
  4275f0:	e28d2030 	add	r2, sp, #48	; 0x30
  4275f4:	e7953003 	ldr	r3, [r5, r3]
  4275f8:	e28d1034 	add	r1, sp, #52	; 0x34
  4275fc:	edcd7a0c 	fsts	s15, [sp, #48]
  427600:	edcd7a0d 	fsts	s15, [sp, #52]
  427604:	e5930000 	ldr	r0, [r3]
  427608:	ebfdc509 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  42760c:	e5943024 	ldr	r3, [r4, #36]
  427610:	e3130001 	tst	r3, #1	; 0x1
  427614:	0a000094 	beq	42786c <_ZN11AnalogStick12processTouchEl+0x2a0>
  427618:	e59f3320 	ldr	r3, [pc, #800]	; 427940 <_ZN11AnalogStick12processTouchEl+0x374>
  42761c:	e1a01006 	mov	r1, r6
  427620:	e7953003 	ldr	r3, [r5, r3]
  427624:	e5937000 	ldr	r7, [r3]
  427628:	e1a00007 	mov	r0, r7
  42762c:	e5973000 	ldr	r3, [r7]
  427630:	e1a0e00f 	mov	lr, pc
  427634:	e593f03c 	ldr	pc, [r3, #60]
  427638:	e5973000 	ldr	r3, [r7]
  42763c:	e1a01006 	mov	r1, r6
  427640:	e1a08000 	mov	r8, r0
  427644:	e1a00007 	mov	r0, r7
  427648:	e1a0e00f 	mov	lr, pc
  42764c:	e593f040 	ldr	pc, [r3, #64]
  427650:	e3580000 	cmp	r8, #0	; 0x0
  427654:	13500001 	cmpne	r0, #1	; 0x1
  427658:	13a0a000 	movne	sl, #0	; 0x0
  42765c:	03a0a001 	moveq	sl, #1	; 0x1
  427660:	0a00008f 	beq	4278a4 <_ZN11AnalogStick12processTouchEl+0x2d8>
  427664:	e3500002 	cmp	r0, #2	; 0x2
  427668:	0a00008d 	beq	4278a4 <_ZN11AnalogStick12processTouchEl+0x2d8>
  42766c:	e5973000 	ldr	r3, [r7]
  427670:	e1a01006 	mov	r1, r6
  427674:	e1a00007 	mov	r0, r7
  427678:	e1a0e00f 	mov	lr, pc
  42767c:	e593f044 	ldr	pc, [r3, #68]
  427680:	ed946a22 	flds	s12, [r4, #136]
  427684:	edd45a21 	flds	s11, [r4, #132]
  427688:	eddd7a0c 	flds	s15, [sp, #48]
  42768c:	ed9d5a0d 	flds	s10, [sp, #52]
  427690:	e3500000 	cmp	r0, #0	; 0x0
  427694:	0e06aa90 	fmsreq	s13, sl
  427698:	01a00008 	moveq	r0, r8
  42769c:	11d030f0 	ldrshne	r3, [r0]
  4276a0:	11d820f0 	ldrshne	r2, [r8]
  4276a4:	01d830f0 	ldrsheq	r3, [r8]
  4276a8:	10632002 	rsbne	r2, r3, r2
  4276ac:	1e062a90 	fmsrne	s13, r2
  4276b0:	e1d820f2 	ldrsh	r2, [r8, #2]
  4276b4:	eef86ae6 	fsitos	s13, s13
  4276b8:	e0632002 	rsb	r2, r3, r2
  4276bc:	ee072a10 	fmsr	s14, r2
  4276c0:	e5943094 	ldr	r3, [r4, #148]
  4276c4:	e3530000 	cmp	r3, #0	; 0x0
  4276c8:	eeb87ac7 	fsitos	s14, s14
  4276cc:	ee756aa6 	fadds	s13, s11, s13
  4276d0:	ee377a06 	fadds	s14, s14, s12
  4276d4:	edc46a23 	fsts	s13, [r4, #140]
  4276d8:	ed847a24 	fsts	s14, [r4, #144]
  4276dc:	e1d810f0 	ldrsh	r1, [r8]
  4276e0:	e1d020f0 	ldrsh	r2, [r0]
  4276e4:	e1d000b2 	ldrh	r0, [r0, #2]
  4276e8:	e0622001 	rsb	r2, r2, r1
  4276ec:	ee072a10 	fmsr	s14, r2
  4276f0:	eeb87ac7 	fsitos	s14, s14
  4276f4:	e1d810b2 	ldrh	r1, [r8, #2]
  4276f8:	eec77a27 	fdivs	s15, s14, s15
  4276fc:	eefd7ae7 	ftosizs	s15, s15
  427700:	ee172a90 	fmrs	r2, s15
  427704:	1a000069 	bne	4278b0 <_ZN11AnalogStick12processTouchEl+0x2e4>
  427708:	e3520000 	cmp	r2, #0	; 0x0
  42770c:	d3a01000 	movle	r1, #0	; 0x0
  427710:	c3a01001 	movgt	r1, #1	; 0x1
  427714:	e1a00003 	mov	r0, r3
  427718:	e1a06003 	mov	r6, r3
  42771c:	e192c006 	orrs	ip, r2, r6
  427720:	e5c41074 	strb	r1, [r4, #116]
  427724:	e5c40075 	strb	r0, [r4, #117]
  427728:	0a00005d 	beq	4278a4 <_ZN11AnalogStick12processTouchEl+0x2d8>
  42772c:	e252c000 	subs	ip, r2, #0	; 0x0
  427730:	13a0c001 	movne	ip, #1	; 0x1
  427734:	e3560000 	cmp	r6, #0	; 0x0
  427738:	13a0c000 	movne	ip, #0	; 0x0
  42773c:	e35c0000 	cmp	ip, #0	; 0x0
  427740:	0a000015 	beq	42779c <_ZN11AnalogStick12processTouchEl+0x1d0>
  427744:	e594006c 	ldr	r0, [r4, #108]
  427748:	e022cfc2 	eor	ip, r2, r2, asr #31
  42774c:	e04ccfc2 	sub	ip, ip, r2, asr #31
  427750:	e150000c 	cmp	r0, ip
  427754:	ba000066 	blt	4278f4 <_ZN11AnalogStick12processTouchEl+0x328>
  427758:	ee072a90 	fmsr	s15, r2
  42775c:	ee060a90 	fmsr	s13, r0
  427760:	eeb88ae7 	fsitos	s16, s15
  427764:	eeb87ae6 	fsitos	s14, s13
  427768:	eec87a07 	fdivs	s15, s16, s14
  42776c:	eef57ac0 	fcmpezs	s15
  427770:	eef1fa10 	fmstat
  427774:	def17a48 	fnegsle	s15, s16
  427778:	dec77a87 	fdivsle	s15, s15, s14
  42777c:	edc47a1e 	fsts	s15, [r4, #120]
  427780:	e3520000 	cmp	r2, #0	; 0x0
  427784:	eddf7a67 	flds	s15, [pc, #412]
  427788:	ed9f7a67 	flds	s14, [pc, #412]
  42778c:	eddf8a67 	flds	s17, [pc, #412]
  427790:	cef07a47 	fcpysgt	s15, s14
  427794:	edc47a1c 	fsts	s15, [r4, #112]
  427798:	ea00001b 	b	42780c <_ZN11AnalogStick12processTouchEl+0x240>
  42779c:	e2561000 	subs	r1, r6, #0	; 0x0
  4277a0:	13a01001 	movne	r1, #1	; 0x1
  4277a4:	e3520000 	cmp	r2, #0	; 0x0
  4277a8:	13a01000 	movne	r1, #0	; 0x0
  4277ac:	e3510000 	cmp	r1, #0	; 0x0
  4277b0:	0a000067 	beq	427954 <_ZN11AnalogStick12processTouchEl+0x388>
  4277b4:	e594206c 	ldr	r2, [r4, #108]
  4277b8:	e0261fc6 	eor	r1, r6, r6, asr #31
  4277bc:	e0411fc6 	sub	r1, r1, r6, asr #31
  4277c0:	e1520001 	cmp	r2, r1
  4277c4:	aa0000bb 	bge	427ab8 <_ZN11AnalogStick12processTouchEl+0x4ec>
  4277c8:	eef77a00 	fconsts	s15, #112
  4277cc:	ee062a10 	fmsr	s12, r2
  4277d0:	e3500000 	cmp	r0, #0	; 0x0
  4277d4:	eeff6a00 	fconsts	s13, #240
  4277d8:	edc47a1e 	fsts	s15, [r4, #120]
  4277dc:	eeb87ac6 	fsitos	s14, s12
  4277e0:	0ef07a66 	fcpyseq	s15, s13
  4277e4:	ee677a87 	fmuls	s15, s15, s14
  4277e8:	eefd7ae7 	ftosizs	s15, s15
  4277ec:	ee176a90 	fmrs	r6, s15
  4277f0:	e3560000 	cmp	r6, #0	; 0x0
  4277f4:	ed9f8a4a 	flds	s16, [pc, #296]
  4277f8:	eddf7a4d 	flds	s15, [pc, #308]
  4277fc:	e2666000 	rsb	r6, r6, #0	; 0x0
  427800:	cef07a48 	fcpysgt	s15, s16
  427804:	ee086a90 	fmsr	s17, r6
  427808:	edc47a1c 	fsts	s15, [r4, #112]
  42780c:	e3530000 	cmp	r3, #0	; 0x0
  427810:	0a00007e 	beq	427a10 <_ZN11AnalogStick12processTouchEl+0x444>
  427814:	e3530001 	cmp	r3, #1	; 0x1
  427818:	0a000094 	beq	427a70 <_ZN11AnalogStick12processTouchEl+0x4a4>
  42781c:	ebfda4a2 	bl	390aac <_ZN12EventManager11getInstanceEv>
  427820:	e59f311c 	ldr	r3, [pc, #284]	; 427944 <_ZN11AnalogStick12processTouchEl+0x378>
  427824:	e1a0100d 	mov	r1, sp
  427828:	edd47a1c 	flds	s15, [r4, #112]
  42782c:	e3a02007 	mov	r2, #7	; 0x7
  427830:	edcd7a02 	fsts	s15, [sp, #8]
  427834:	e7953003 	ldr	r3, [r5, r3]
  427838:	edd47a1e 	flds	s15, [r4, #120]
  42783c:	e58d2004 	str	r2, [sp, #4]
  427840:	edcd7a03 	fsts	s15, [sp, #12]
  427844:	e2833008 	add	r3, r3, #8	; 0x8
  427848:	e58d3000 	str	r3, [sp]
  42784c:	eb068599 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  427850:	e59f30f8 	ldr	r3, [pc, #248]	; 427950 <_ZN11AnalogStick12processTouchEl+0x384>
  427854:	e7953003 	ldr	r3, [r5, r3]
  427858:	e2833008 	add	r3, r3, #8	; 0x8
  42785c:	e58d3000 	str	r3, [sp]
  427860:	eef88ae8 	fsitos	s17, s17
  427864:	ed848a1f 	fsts	s16, [r4, #124]
  427868:	edc48a20 	fsts	s17, [r4, #128]
  42786c:	e5943000 	ldr	r3, [r4]
  427870:	e1a00004 	mov	r0, r4
  427874:	e1a0e00f 	mov	lr, pc
  427878:	e593f018 	ldr	pc, [r3, #24]
  42787c:	e3500000 	cmp	r0, #0	; 0x0
  427880:	0a000007 	beq	4278a4 <_ZN11AnalogStick12processTouchEl+0x2d8>
  427884:	e5943000 	ldr	r3, [r4]
  427888:	e1a00004 	mov	r0, r4
  42788c:	e1a0e00f 	mov	lr, pc
  427890:	e593f020 	ldr	pc, [r3, #32]
  427894:	e3500000 	cmp	r0, #0	; 0x0
  427898:	05943024 	ldreq	r3, [r4, #36]
  42789c:	03833002 	orreq	r3, r3, #2	; 0x2
  4278a0:	05843024 	streq	r3, [r4, #36]
  4278a4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4278a8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4278ac:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4278b0:	e6bf0070 	sxth	r0, r0
  4278b4:	e6bf1071 	sxth	r1, r1
  4278b8:	e0611000 	rsb	r1, r1, r0
  4278bc:	ee071a90 	fmsr	s15, r1
  4278c0:	eef87ae7 	fsitos	s15, s15
  4278c4:	e3530001 	cmp	r3, #1	; 0x1
  4278c8:	eec77a85 	fdivs	s15, s15, s10
  4278cc:	eefd7ae7 	ftosizs	s15, s15
  4278d0:	ee176a90 	fmrs	r6, s15
  4278d4:	0a00005f 	beq	427a58 <_ZN11AnalogStick12processTouchEl+0x48c>
  4278d8:	e3520000 	cmp	r2, #0	; 0x0
  4278dc:	d3a01000 	movle	r1, #0	; 0x0
  4278e0:	c3a01001 	movgt	r1, #1	; 0x1
  4278e4:	e3560000 	cmp	r6, #0	; 0x0
  4278e8:	d3a00000 	movle	r0, #0	; 0x0
  4278ec:	c3a00001 	movgt	r0, #1	; 0x1
  4278f0:	eaffff89 	b	42771c <_ZN11AnalogStick12processTouchEl+0x150>
  4278f4:	eef77a00 	fconsts	s15, #112
  4278f8:	ee060a10 	fmsr	s12, r0
  4278fc:	e3510000 	cmp	r1, #0	; 0x0
  427900:	eeff6a00 	fconsts	s13, #240
  427904:	edc47a1e 	fsts	s15, [r4, #120]
  427908:	eeb87ac6 	fsitos	s14, s12
  42790c:	0ef07a66 	fcpyseq	s15, s13
  427910:	ee677a87 	fmuls	s15, s15, s14
  427914:	eefd7ae7 	ftosizs	s15, s15
  427918:	ee172a90 	fmrs	r2, s15
  42791c:	eeb88ae7 	fsitos	s16, s15
  427920:	eaffff96 	b	427780 <_ZN11AnalogStick12processTouchEl+0x1b4>
  427924:	00000000 	.word	0x00000000
  427928:	3fc90fdb 	.word	0x3fc90fdb
  42792c:	bfc90fdb 	.word	0xbfc90fdb
  427930:	00000000 	.word	0x00000000
  427934:	40490fdb 	.word	0x40490fdb
  427938:	00a5dec0 	.word	0x00a5dec0
  42793c:	000047e0 	.word	0x000047e0
  427940:	00000654 	.word	0x00000654
  427944:	00004a28 	.word	0x00004a28
  427948:	00001a98 	.word	0x00001a98
  42794c:	00003a04 	.word	0x00003a04
  427950:	00000b74 	.word	0x00000b74
  427954:	ee062a10 	fmsr	s12, r2
  427958:	eeb88ac6 	fsitos	s16, s12
  42795c:	ed949a1b 	flds	s18, [r4, #108]
  427960:	eeb77ac8 	fcvtds	d7, s16
  427964:	ee276b07 	fmuld	d6, d7, d7
  427968:	ee076a10 	fmsr	s14, r6
  42796c:	eef88ac7 	fsitos	s17, s14
  427970:	eeb77ae8 	fcvtds	d7, s17
  427974:	ee076b07 	fmacd	d6, d7, d7
  427978:	eeb17bc6 	fsqrtd	d7, d6
  42797c:	eeb47b47 	fcmpd	d7, d7
  427980:	eeb89ac9 	fsitos	s18, s18
  427984:	eef1fa10 	fmstat
  427988:	0a000002 	beq	427998 <_ZN11AnalogStick12processTouchEl+0x3cc>
  42798c:	ec510b16 	vmov	r0, r1, d6
  427990:	ebfd23d4 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  427994:	ec410b17 	vmov	d7, r0, r1
  427998:	eeb77bc7 	fcvtsd	s14, d7
  42799c:	eeb47ac9 	fcmpes	s14, s18
  4279a0:	eef1fa10 	fmstat
  4279a4:	dec77a09 	fdivsle	s15, s14, s18
  4279a8:	ddc47a1e 	fstsle	s15, [r4, #120]
  4279ac:	da00000a 	ble	4279dc <_ZN11AnalogStick12processTouchEl+0x410>
  4279b0:	eec97a07 	fdivs	s15, s18, s14
  4279b4:	ee287a27 	fmuls	s14, s16, s15
  4279b8:	ee687aa7 	fmuls	s15, s17, s15
  4279bc:	eefd7ae7 	ftosizs	s15, s15
  4279c0:	ee176a90 	fmrs	r6, s15
  4279c4:	eef77a00 	fconsts	s15, #112
  4279c8:	eebd7ac7 	ftosizs	s14, s14
  4279cc:	edc47a1e 	fsts	s15, [r4, #120]
  4279d0:	ee076a90 	fmsr	s15, r6
  4279d4:	eeb88ac7 	fsitos	s16, s14
  4279d8:	eef88ae7 	fsitos	s17, s15
  4279dc:	eeb76ae8 	fcvtds	d6, s17
  4279e0:	e2666000 	rsb	r6, r6, #0	; 0x0
  4279e4:	ee086a90 	fmsr	s17, r6
  4279e8:	eeb77ac8 	fcvtds	d7, s16
  4279ec:	ec532b16 	vmov	r2, r3, d6
  4279f0:	ec510b17 	vmov	r0, r1, d7
  4279f4:	ebfd230a 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4279f8:	e5943094 	ldr	r3, [r4, #148]
  4279fc:	ec410b16 	vmov	d6, r0, r1
  427a00:	eef77bc6 	fcvtsd	s15, d6
  427a04:	eef17a67 	fnegs	s15, s15
  427a08:	edc47a1c 	fsts	s15, [r4, #112]
  427a0c:	eaffff7e 	b	42780c <_ZN11AnalogStick12processTouchEl+0x240>
  427a10:	ebfda425 	bl	390aac <_ZN12EventManager11getInstanceEv>
  427a14:	e51f30d4 	ldr	r3, [pc, #-212]	; 427948 <_ZN11AnalogStick12processTouchEl+0x37c>
  427a18:	e5d42074 	ldrb	r2, [r4, #116]
  427a1c:	e28d1020 	add	r1, sp, #32	; 0x20
  427a20:	edd47a1e 	flds	s15, [r4, #120]
  427a24:	edcd7a0b 	fsts	s15, [sp, #44]
  427a28:	e7953003 	ldr	r3, [r5, r3]
  427a2c:	e5cd2028 	strb	r2, [sp, #40]
  427a30:	e3a02009 	mov	r2, #9	; 0x9
  427a34:	e2833008 	add	r3, r3, #8	; 0x8
  427a38:	e58d2024 	str	r2, [sp, #36]
  427a3c:	e58d3020 	str	r3, [sp, #32]
  427a40:	eb06851c 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  427a44:	e51f30fc 	ldr	r3, [pc, #-252]	; 427950 <_ZN11AnalogStick12processTouchEl+0x384>
  427a48:	e7953003 	ldr	r3, [r5, r3]
  427a4c:	e2833008 	add	r3, r3, #8	; 0x8
  427a50:	e58d3020 	str	r3, [sp, #32]
  427a54:	eaffff81 	b	427860 <_ZN11AnalogStick12processTouchEl+0x294>
  427a58:	e3a01000 	mov	r1, #0	; 0x0
  427a5c:	e1560001 	cmp	r6, r1
  427a60:	d3a00000 	movle	r0, #0	; 0x0
  427a64:	c3a00001 	movgt	r0, #1	; 0x1
  427a68:	e1a02001 	mov	r2, r1
  427a6c:	eaffff2a 	b	42771c <_ZN11AnalogStick12processTouchEl+0x150>
  427a70:	ebfda40d 	bl	390aac <_ZN12EventManager11getInstanceEv>
  427a74:	e51f3130 	ldr	r3, [pc, #-304]	; 42794c <_ZN11AnalogStick12processTouchEl+0x380>
  427a78:	e5d42075 	ldrb	r2, [r4, #117]
  427a7c:	e28d1010 	add	r1, sp, #16	; 0x10
  427a80:	edd47a1e 	flds	s15, [r4, #120]
  427a84:	edcd7a07 	fsts	s15, [sp, #28]
  427a88:	e7953003 	ldr	r3, [r5, r3]
  427a8c:	e5cd2018 	strb	r2, [sp, #24]
  427a90:	e3a0200b 	mov	r2, #11	; 0xb
  427a94:	e2833008 	add	r3, r3, #8	; 0x8
  427a98:	e58d2014 	str	r2, [sp, #20]
  427a9c:	e58d3010 	str	r3, [sp, #16]
  427aa0:	eb068504 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  427aa4:	e51f315c 	ldr	r3, [pc, #-348]	; 427950 <_ZN11AnalogStick12processTouchEl+0x384>
  427aa8:	e7953003 	ldr	r3, [r5, r3]
  427aac:	e2833008 	add	r3, r3, #8	; 0x8
  427ab0:	e58d3010 	str	r3, [sp, #16]
  427ab4:	eaffff69 	b	427860 <_ZN11AnalogStick12processTouchEl+0x294>
  427ab8:	ee062a90 	fmsr	s13, r2
  427abc:	ee076a90 	fmsr	s15, r6
  427ac0:	eeb87ae6 	fsitos	s14, s13
  427ac4:	eef86ae7 	fsitos	s13, s15
  427ac8:	eec67a87 	fdivs	s15, s13, s14
  427acc:	eef57ac0 	fcmpezs	s15
  427ad0:	eef1fa10 	fmstat
  427ad4:	def16a66 	fnegsle	s13, s13
  427ad8:	dec67a87 	fdivsle	s15, s13, s14
  427adc:	edc47a1e 	fsts	s15, [r4, #120]
  427ae0:	eaffff42 	b	4277f0 <_ZN11AnalogStick12processTouchEl+0x224>
