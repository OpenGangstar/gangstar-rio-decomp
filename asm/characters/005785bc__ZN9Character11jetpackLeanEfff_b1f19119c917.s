/* _ZN9Character11jetpackLeanEfff
 * Character::jetpackLean(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27754
 * Address: 0x005785bc  Size: 0x46c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27754
 * Status: analysis listing
 */

005785bc <_ZN9Character11jetpackLeanEfff>:
  5785bc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5785c0:	ed2d8b02 	vstmdb	sp!, {d8}
  5785c4:	e280506c 	add	r5, r0, #108	; 0x6c
  5785c8:	ee081a90 	fmsr	s17, r1
  5785cc:	e24dd018 	sub	sp, sp, #24	; 0x18
  5785d0:	e1a06000 	mov	r6, r0
  5785d4:	e3a010b2 	mov	r1, #178	; 0xb2
  5785d8:	e1a00005 	mov	r0, r5
  5785dc:	e58d300c 	str	r3, [sp, #12]
  5785e0:	ee082a10 	fmsr	s16, r2
  5785e4:	ebfd5365 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5785e8:	e59f43c0 	ldr	r4, [pc, #960]	; 5789b0 <_ZN9Character11jetpackLeanEfff+0x3f4>
  5785ec:	e08f4004 	add	r4, pc, r4
  5785f0:	e250c000 	subs	ip, r0, #0	; 0x0
  5785f4:	0a000002 	beq	578604 <_ZN9Character11jetpackLeanEfff+0x48>
  5785f8:	e28dd018 	add	sp, sp, #24	; 0x18
  5785fc:	ecbd8b02 	vldmia	sp!, {d8}
  578600:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  578604:	e59fe3a8 	ldr	lr, [pc, #936]	; 5789b4 <_ZN9Character11jetpackLeanEfff+0x3f8>
  578608:	e1a00006 	mov	r0, r6
  57860c:	e59f83a4 	ldr	r8, [pc, #932]	; 5789b8 <_ZN9Character11jetpackLeanEfff+0x3fc>
  578610:	e3a0105a 	mov	r1, #90	; 0x5a
  578614:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  578618:	e3a0307d 	mov	r3, #125	; 0x7d
  57861c:	e794e00e 	ldr	lr, [r4, lr]
  578620:	e58dc004 	str	ip, [sp, #4]
  578624:	e58de000 	str	lr, [sp]
  578628:	ebfffb14 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57862c:	e7947008 	ldr	r7, [r4, r8]
  578630:	e5970000 	ldr	r0, [r7]
  578634:	e3500000 	cmp	r0, #0	; 0x0
  578638:	0a0000ce 	beq	578978 <_ZN9Character11jetpackLeanEfff+0x3bc>
  57863c:	e2867070 	add	r7, r6, #112	; 0x70
  578640:	e3a0205a 	mov	r2, #90	; 0x5a
  578644:	e1a01007 	mov	r1, r7
  578648:	eb01ba0b 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  57864c:	e7948008 	ldr	r8, [r4, r8]
  578650:	e1a0a000 	mov	sl, r0
  578654:	e5980000 	ldr	r0, [r8]
  578658:	e3500000 	cmp	r0, #0	; 0x0
  57865c:	0a0000b8 	beq	578944 <_ZN9Character11jetpackLeanEfff+0x388>
  578660:	e1a01007 	mov	r1, r7
  578664:	e3a02061 	mov	r2, #97	; 0x61
  578668:	eb01ba03 	bl	5e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>
  57866c:	e1a0100a 	mov	r1, sl
  578670:	e1a07000 	mov	r7, r0
  578674:	e1a00005 	mov	r0, r5
  578678:	e1a02007 	mov	r2, r7
  57867c:	ebfd59b5 	bl	4ced58 <_ZN17CharacterAnimator21setMainAnimationClipsEii>
  578680:	e3a01000 	mov	r1, #0	; 0x0
  578684:	e1a00005 	mov	r0, r5
  578688:	e1a02001 	mov	r2, r1
  57868c:	ebfd598b 	bl	4cecc0 <_ZN17CharacterAnimator21setMainAnimationScaleEff>
  578690:	e3770001 	cmn	r7, #1	; 0x1
  578694:	0a0000a3 	beq	578928 <_ZN9Character11jetpackLeanEfff+0x36c>
  578698:	e59f331c 	ldr	r3, [pc, #796]	; 5789bc <_ZN9Character11jetpackLeanEfff+0x400>
  57869c:	e7943003 	ldr	r3, [r4, r3]
  5786a0:	e5d33000 	ldrb	r3, [r3]
  5786a4:	e3530000 	cmp	r3, #0	; 0x0
  5786a8:	1a000083 	bne	5788bc <_ZN9Character11jetpackLeanEfff+0x300>
  5786ac:	e59f830c 	ldr	r8, [pc, #780]	; 5789c0 <_ZN9Character11jetpackLeanEfff+0x404>
  5786b0:	e1a00005 	mov	r0, r5
  5786b4:	e59f7308 	ldr	r7, [pc, #776]	; 5789c4 <_ZN9Character11jetpackLeanEfff+0x408>
  5786b8:	e7943008 	ldr	r3, [r4, r8]
  5786bc:	e5d33000 	ldrb	r3, [r3]
  5786c0:	e3530000 	cmp	r3, #0	; 0x0
  5786c4:	e7943007 	ldr	r3, [r4, r7]
  5786c8:	0ddf7ab7 	fldseq	s15, [pc, #732]
  5786cc:	0dcd7a03 	fstseq	s15, [sp, #12]
  5786d0:	e5d33000 	ldrb	r3, [r3]
  5786d4:	e3530000 	cmp	r3, #0	; 0x0
  5786d8:	e59f32e8 	ldr	r3, [pc, #744]	; 5789c8 <_ZN9Character11jetpackLeanEfff+0x40c>
  5786dc:	0ef77a00 	fconstseq	s15, #112
  5786e0:	159d200c 	ldrne	r2, [sp, #12]
  5786e4:	e08f3003 	add	r3, pc, r3
  5786e8:	0e172a90 	fmrseq	r2, s15
  5786ec:	0dcd7a03 	fstseq	s15, [sp, #12]
  5786f0:	eef77a00 	fconsts	s15, #112
  5786f4:	ee052a10 	fmsr	s10, r2
  5786f8:	e1a01002 	mov	r1, r2
  5786fc:	e5832000 	str	r2, [r3]
  578700:	ee375ac5 	fsubs	s10, s15, s10
  578704:	ee152a10 	fmrs	r2, s10
  578708:	ebfd5978 	bl	4cecf0 <_ZN17CharacterAnimator23setMainAnimationWeightsEff>
  57870c:	eef77a00 	fconsts	s15, #112
  578710:	e1a00006 	mov	r0, r6
  578714:	ee378ac8 	fsubs	s16, s15, s16
  578718:	ee778ae8 	fsubs	s17, s15, s17
  57871c:	eef67a00 	fconsts	s15, #96
  578720:	ee287a27 	fmuls	s14, s16, s15
  578724:	ee687aa7 	fmuls	s15, s17, s15
  578728:	ed8d7a04 	fsts	s14, [sp, #16]
  57872c:	edcd7a05 	fsts	s15, [sp, #20]
  578730:	ebffc973 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  578734:	e3500000 	cmp	r0, #0	; 0x0
  578738:	0a000011 	beq	578784 <_ZN9Character11jetpackLeanEfff+0x1c8>
  57873c:	e59f3288 	ldr	r3, [pc, #648]	; 5789cc <_ZN9Character11jetpackLeanEfff+0x410>
  578740:	e7943003 	ldr	r3, [r4, r3]
  578744:	e5d33000 	ldrb	r3, [r3]
  578748:	e3530000 	cmp	r3, #0	; 0x0
  57874c:	1a00006c 	bne	578904 <_ZN9Character11jetpackLeanEfff+0x348>
  578750:	e59f2278 	ldr	r2, [pc, #632]	; 5789d0 <_ZN9Character11jetpackLeanEfff+0x414>
  578754:	eddd7a05 	flds	s15, [sp, #20]
  578758:	e59f3274 	ldr	r3, [pc, #628]	; 5789d4 <_ZN9Character11jetpackLeanEfff+0x418>
  57875c:	e7942002 	ldr	r2, [r4, r2]
  578760:	e08f3003 	add	r3, pc, r3
  578764:	edc37a00 	fsts	s15, [r3]
  578768:	e5d23000 	ldrb	r3, [r2]
  57876c:	e3530000 	cmp	r3, #0	; 0x0
  578770:	1a00005a 	bne	5788e0 <_ZN9Character11jetpackLeanEfff+0x324>
  578774:	e59f325c 	ldr	r3, [pc, #604]	; 5789d8 <_ZN9Character11jetpackLeanEfff+0x41c>
  578778:	eddd7a04 	flds	s15, [sp, #16]
  57877c:	e08f3003 	add	r3, pc, r3
  578780:	edc37a00 	fsts	s15, [r3]
  578784:	e7943008 	ldr	r3, [r4, r8]
  578788:	e5d33000 	ldrb	r3, [r3]
  57878c:	e3530000 	cmp	r3, #0	; 0x0
  578790:	e7943007 	ldr	r3, [r4, r7]
  578794:	1ddd7a05 	fldsne	s15, [sp, #20]
  578798:	0ef67a00 	fconstseq	s15, #96
  57879c:	e5d33000 	ldrb	r3, [r3]
  5787a0:	0dcd7a05 	fstseq	s15, [sp, #20]
  5787a4:	e3530000 	cmp	r3, #0	; 0x0
  5787a8:	e59f322c 	ldr	r3, [pc, #556]	; 5789dc <_ZN9Character11jetpackLeanEfff+0x420>
  5787ac:	0eb67a00 	fconstseq	s14, #96
  5787b0:	e7943003 	ldr	r3, [r4, r3]
  5787b4:	e5d33000 	ldrb	r3, [r3]
  5787b8:	0d8d7a04 	fstseq	s14, [sp, #16]
  5787bc:	e3530000 	cmp	r3, #0	; 0x0
  5787c0:	0d9d7a04 	fldseq	s14, [sp, #16]
  5787c4:	0a000037 	beq	5788a8 <_ZN9Character11jetpackLeanEfff+0x2ec>
  5787c8:	e59f3210 	ldr	r3, [pc, #528]	; 5789e0 <_ZN9Character11jetpackLeanEfff+0x424>
  5787cc:	e08f3003 	add	r3, pc, r3
  5787d0:	ed937a00 	flds	s14, [r3]
  5787d4:	eeb47a67 	fcmps	s14, s15
  5787d8:	eef1fa10 	fmstat
  5787dc:	1a00000d 	bne	578818 <_ZN9Character11jetpackLeanEfff+0x25c>
  5787e0:	e59f31fc 	ldr	r3, [pc, #508]	; 5789e4 <_ZN9Character11jetpackLeanEfff+0x428>
  5787e4:	ed9d7a04 	flds	s14, [sp, #16]
  5787e8:	e08f3003 	add	r3, pc, r3
  5787ec:	edd36a00 	flds	s13, [r3]
  5787f0:	eeb47a66 	fcmps	s14, s13
  5787f4:	eef1fa10 	fmstat
  5787f8:	1a000006 	bne	578818 <_ZN9Character11jetpackLeanEfff+0x25c>
  5787fc:	e59f31e4 	ldr	r3, [pc, #484]	; 5789e8 <_ZN9Character11jetpackLeanEfff+0x42c>
  578800:	ed9d6a03 	flds	s12, [sp, #12]
  578804:	e08f3003 	add	r3, pc, r3
  578808:	edd36a00 	flds	s13, [r3]
  57880c:	eeb46a66 	fcmps	s12, s13
  578810:	eef1fa10 	fmstat
  578814:	0a000023 	beq	5788a8 <_ZN9Character11jetpackLeanEfff+0x2ec>
  578818:	eeb76ae7 	fcvtds	d6, s15
  57881c:	e59f01c8 	ldr	r0, [pc, #456]	; 5789ec <_ZN9Character11jetpackLeanEfff+0x430>
  578820:	e08f0000 	add	r0, pc, r0
  578824:	ec532b16 	vmov	r2, r3, d6
  578828:	eb0e31b6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  57882c:	eddd7a04 	flds	s15, [sp, #16]
  578830:	eeb75ae7 	fcvtds	d5, s15
  578834:	e59f01b4 	ldr	r0, [pc, #436]	; 5789f0 <_ZN9Character11jetpackLeanEfff+0x434>
  578838:	e08f0000 	add	r0, pc, r0
  57883c:	ec532b15 	vmov	r2, r3, d5
  578840:	eb0e31b0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  578844:	eeb76a00 	fconsts	s12, #112
  578848:	eddd7a03 	flds	s15, [sp, #12]
  57884c:	e59f01a0 	ldr	r0, [pc, #416]	; 5789f4 <_ZN9Character11jetpackLeanEfff+0x438>
  578850:	e08f0000 	add	r0, pc, r0
  578854:	ee366a67 	fsubs	s12, s12, s15
  578858:	eeb75ae7 	fcvtds	d5, s15
  57885c:	eeb76ac6 	fcvtds	d6, s12
  578860:	ec532b15 	vmov	r2, r3, d5
  578864:	ed8d6b00 	vstr	d6, [sp]
  578868:	eb0e31a6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  57886c:	e59f0184 	ldr	r0, [pc, #388]	; 5789f8 <_ZN9Character11jetpackLeanEfff+0x43c>
  578870:	e08f0000 	add	r0, pc, r0
  578874:	eb0e31a3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  578878:	e59f117c 	ldr	r1, [pc, #380]	; 5789fc <_ZN9Character11jetpackLeanEfff+0x440>
  57887c:	e59f217c 	ldr	r2, [pc, #380]	; 578a00 <_ZN9Character11jetpackLeanEfff+0x444>
  578880:	eddd7a05 	flds	s15, [sp, #20]
  578884:	e59f3178 	ldr	r3, [pc, #376]	; 578a04 <_ZN9Character11jetpackLeanEfff+0x448>
  578888:	e08f1001 	add	r1, pc, r1
  57888c:	e08f2002 	add	r2, pc, r2
  578890:	ed9d7a04 	flds	s14, [sp, #16]
  578894:	e08f3003 	add	r3, pc, r3
  578898:	eddd6a03 	flds	s13, [sp, #12]
  57889c:	edc17a00 	fsts	s15, [r1]
  5788a0:	ed827a00 	fsts	s14, [r2]
  5788a4:	edc36a00 	fsts	s13, [r3]
  5788a8:	e1a00005 	mov	r0, r5
  5788ac:	ee171a90 	fmrs	r1, s15
  5788b0:	ee172a10 	fmrs	r2, s14
  5788b4:	ebfd591b 	bl	4ced28 <_ZN17CharacterAnimator21setMainAnimationFrameEff>
  5788b8:	eaffff4e 	b	5785f8 <_ZN9Character11jetpackLeanEfff+0x3c>
  5788bc:	e59f3144 	ldr	r3, [pc, #324]	; 578a08 <_ZN9Character11jetpackLeanEfff+0x44c>
  5788c0:	e28d000c 	add	r0, sp, #12	; 0xc
  5788c4:	e59f2140 	ldr	r2, [pc, #320]	; 578a0c <_ZN9Character11jetpackLeanEfff+0x450>
  5788c8:	e7943003 	ldr	r3, [r4, r3]
  5788cc:	e08f2002 	add	r2, pc, r2
  5788d0:	e5921000 	ldr	r1, [r2]
  5788d4:	e5932000 	ldr	r2, [r3]
  5788d8:	ebfffe92 	bl	578328 <_Z6smoothRfff>
  5788dc:	eaffff72 	b	5786ac <_ZN9Character11jetpackLeanEfff+0xf0>
  5788e0:	e59f3128 	ldr	r3, [pc, #296]	; 578a10 <_ZN9Character11jetpackLeanEfff+0x454>
  5788e4:	e28d0010 	add	r0, sp, #16	; 0x10
  5788e8:	e59f2124 	ldr	r2, [pc, #292]	; 578a14 <_ZN9Character11jetpackLeanEfff+0x458>
  5788ec:	e7943003 	ldr	r3, [r4, r3]
  5788f0:	e08f2002 	add	r2, pc, r2
  5788f4:	e5921000 	ldr	r1, [r2]
  5788f8:	e5932000 	ldr	r2, [r3]
  5788fc:	ebfffe89 	bl	578328 <_Z6smoothRfff>
  578900:	eaffff9b 	b	578774 <_ZN9Character11jetpackLeanEfff+0x1b8>
  578904:	e59f310c 	ldr	r3, [pc, #268]	; 578a18 <_ZN9Character11jetpackLeanEfff+0x45c>
  578908:	e28d0014 	add	r0, sp, #20	; 0x14
  57890c:	e59f2108 	ldr	r2, [pc, #264]	; 578a1c <_ZN9Character11jetpackLeanEfff+0x460>
  578910:	e7943003 	ldr	r3, [r4, r3]
  578914:	e08f2002 	add	r2, pc, r2
  578918:	e5921000 	ldr	r1, [r2]
  57891c:	e5932000 	ldr	r2, [r3]
  578920:	ebfffe80 	bl	578328 <_Z6smoothRfff>
  578924:	eaffff89 	b	578750 <_ZN9Character11jetpackLeanEfff+0x194>
  578928:	e1a00005 	mov	r0, r5
  57892c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  578930:	e3a02000 	mov	r2, #0	; 0x0
  578934:	e59f8084 	ldr	r8, [pc, #132]	; 5789c0 <_ZN9Character11jetpackLeanEfff+0x404>
  578938:	ebfd58ec 	bl	4cecf0 <_ZN17CharacterAnimator23setMainAnimationWeightsEff>
  57893c:	e59f7080 	ldr	r7, [pc, #128]	; 5789c4 <_ZN9Character11jetpackLeanEfff+0x408>
  578940:	eaffff71 	b	57870c <_ZN9Character11jetpackLeanEfff+0x150>
  578944:	e59f10d4 	ldr	r1, [pc, #212]	; 578a20 <_ZN9Character11jetpackLeanEfff+0x464>
  578948:	e3a020c0 	mov	r2, #192	; 0xc0
  57894c:	e3a03001 	mov	r3, #1	; 0x1
  578950:	e3a0004c 	mov	r0, #76	; 0x4c
  578954:	e08f1001 	add	r1, pc, r1
  578958:	ebf84e53 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57895c:	e1a09000 	mov	r9, r0
  578960:	eb01b3d4 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  578964:	e1a00009 	mov	r0, r9
  578968:	e5889000 	str	r9, [r8]
  57896c:	eb01b422 	bl	5e59fc <_ZN16AnimationManager4initEv>
  578970:	e5980000 	ldr	r0, [r8]
  578974:	eaffff39 	b	578660 <_ZN9Character11jetpackLeanEfff+0xa4>
  578978:	e59f10a4 	ldr	r1, [pc, #164]	; 578a24 <_ZN9Character11jetpackLeanEfff+0x468>
  57897c:	e3a020c0 	mov	r2, #192	; 0xc0
  578980:	e3a03001 	mov	r3, #1	; 0x1
  578984:	e3a0004c 	mov	r0, #76	; 0x4c
  578988:	e08f1001 	add	r1, pc, r1
  57898c:	ebf84e46 	bl	38c2ac <_Z11CustomAllocjPKcii>
  578990:	e1a0a000 	mov	sl, r0
  578994:	eb01b3c7 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  578998:	e1a0000a 	mov	r0, sl
  57899c:	e587a000 	str	sl, [r7]
  5789a0:	eb01b415 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5789a4:	e5970000 	ldr	r0, [r7]
  5789a8:	eaffff23 	b	57863c <_ZN9Character11jetpackLeanEfff+0x80>
  5789ac:	00000000 	.word	0x00000000
  5789b0:	0090ceb8 	.word	0x0090ceb8
  5789b4:	00002340 	.word	0x00002340
  5789b8:	00004638 	.word	0x00004638
  5789bc:	00003354 	.word	0x00003354
  5789c0:	00003960 	.word	0x00003960
  5789c4:	00002810 	.word	0x00002810
  5789c8:	00ab7e54 	.word	0x00ab7e54
  5789cc:	00000fd8 	.word	0x00000fd8
  5789d0:	00002098 	.word	0x00002098
  5789d4:	00ab7ddc 	.word	0x00ab7ddc
  5789d8:	00ab7dc4 	.word	0x00ab7dc4
  5789dc:	000027b0 	.word	0x000027b0
  5789e0:	00913db4 	.word	0x00913db4
  5789e4:	00913d9c 	.word	0x00913d9c
  5789e8:	00913d84 	.word	0x00913d84
  5789ec:	007d6048 	.word	0x007d6048
  5789f0:	007d603c 	.word	0x007d603c
  5789f4:	007d6030 	.word	0x007d6030
  5789f8:	0081d494 	.word	0x0081d494
  5789fc:	00913cf8 	.word	0x00913cf8
  578a00:	00913cf8 	.word	0x00913cf8
  578a04:	00913cf4 	.word	0x00913cf4
  578a08:	000010e8 	.word	0x000010e8
  578a0c:	00ab7c6c 	.word	0x00ab7c6c
  578a10:	00003680 	.word	0x00003680
  578a14:	00ab7c50 	.word	0x00ab7c50
  578a18:	00002528 	.word	0x00002528
  578a1c:	00ab7c28 	.word	0x00ab7c28
  578a20:	007be0a4 	.word	0x007be0a4
  578a24:	007be070 	.word	0x007be070
