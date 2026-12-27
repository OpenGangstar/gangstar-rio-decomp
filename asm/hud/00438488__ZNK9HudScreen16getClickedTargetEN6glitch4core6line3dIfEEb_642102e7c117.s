/* _ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb
 * HudScreen::getClickedTarget(glitch::core::line3d<float>, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31588
 * Address: 0x00438488  Size: 0xd90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31588
 * Status: analysis listing
 */

00438488 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb>:
  438488:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43848c:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  438490:	e59f6060 	ldr	r6, [pc, #96]	; 4384f8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x70>
  438494:	e59f3060 	ldr	r3, [pc, #96]	; 4384fc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x74>
  438498:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  43849c:	e08f6006 	add	r6, pc, r6
  4384a0:	e1a05001 	mov	r5, r1
  4384a4:	e3a01000 	mov	r1, #0	; 0x0
  4384a8:	e1a0b002 	mov	fp, r2
  4384ac:	e7960003 	ldr	r0, [r6, r3]
  4384b0:	eb06960a 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4384b4:	e2504000 	subs	r4, r0, #0	; 0x0
  4384b8:	0a00015c 	beq	438a30 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x5a8>
  4384bc:	e59f103c 	ldr	r1, [pc, #60]	; 438500 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x78>
  4384c0:	e30a0aab 	movw	r0, #43691	; 0xaaab
  4384c4:	e59f3038 	ldr	r3, [pc, #56]	; 438504 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x7c>
  4384c8:	e3400aaa 	movt	r0, #2730	; 0xaaa
  4384cc:	e28d2090 	add	r2, sp, #144	; 0x90
  4384d0:	e59fa030 	ldr	sl, [pc, #48]	; 438508 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x80>
  4384d4:	e59f9030 	ldr	r9, [pc, #48]	; 43850c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x84>
  4384d8:	eddffa05 	flds	s31, [pc, #20]
  4384dc:	e58d0040 	str	r0, [sp, #64]
  4384e0:	ed9fca0a 	flds	s24, [pc, #40]
  4384e4:	e58d1038 	str	r1, [sp, #56]
  4384e8:	e58d2034 	str	r2, [sp, #52]
  4384ec:	e58d303c 	str	r3, [sp, #60]
  4384f0:	ea00000e 	b	438530 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xa8>
  4384f4:	471c4000 	.word	0x471c4000
  4384f8:	00a4d008 	.word	0x00a4d008
  4384fc:	00003600 	.word	0x00003600
  438500:	00002014 	.word	0x00002014
  438504:	0000173c 	.word	0x0000173c
  438508:	00003748 	.word	0x00003748
  43850c:	000016ac 	.word	0x000016ac
  438510:	00000000 	.word	0x00000000
  438514:	e594304c 	ldr	r3, [r4, #76]
  438518:	e5933010 	ldr	r3, [r3, #16]
  43851c:	e353000a 	cmp	r3, #10	; 0xa
  438520:	0a000004 	beq	438538 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xb0>
  438524:	e5944014 	ldr	r4, [r4, #20]
  438528:	e3540000 	cmp	r4, #0	; 0x0
  43852c:	0a00013f 	beq	438a30 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x5a8>
  438530:	e35b0000 	cmp	fp, #0	; 0x0
  438534:	1afffff6 	bne	438514 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x8c>
  438538:	e1a00004 	mov	r0, r4
  43853c:	ebfe4f2c 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  438540:	e5943000 	ldr	r3, [r4]
  438544:	e1a00004 	mov	r0, r4
  438548:	e1a0e00f 	mov	lr, pc
  43854c:	e593f068 	ldr	pc, [r3, #104]
  438550:	e1a00004 	mov	r0, r4
  438554:	ebfe53e6 	bl	3cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>
  438558:	e796700a 	ldr	r7, [r6, sl]
  43855c:	e5973000 	ldr	r3, [r7]
  438560:	e1a00003 	mov	r0, r3
  438564:	e5933000 	ldr	r3, [r3]
  438568:	e1a0e00f 	mov	lr, pc
  43856c:	e593f140 	ldr	pc, [r3, #320]
  438570:	e5943000 	ldr	r3, [r4]
  438574:	e1a00004 	mov	r0, r4
  438578:	e1a0e00f 	mov	lr, pc
  43857c:	e593f098 	ldr	pc, [r3, #152]
  438580:	e1a00004 	mov	r0, r4
  438584:	ebfe4f1a 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  438588:	e3500000 	cmp	r0, #0	; 0x0
  43858c:	0affffe4 	beq	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438590:	e5943000 	ldr	r3, [r4]
  438594:	e1a00004 	mov	r0, r4
  438598:	e1a0e00f 	mov	lr, pc
  43859c:	e593f068 	ldr	pc, [r3, #104]
  4385a0:	e3500000 	cmp	r0, #0	; 0x0
  4385a4:	0affffde 	beq	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4385a8:	e1a00004 	mov	r0, r4
  4385ac:	ebfe53d0 	bl	3cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>
  4385b0:	e3500000 	cmp	r0, #0	; 0x0
  4385b4:	0affffda 	beq	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4385b8:	e5943008 	ldr	r3, [r4, #8]
  4385bc:	e3130004 	tst	r3, #4	; 0x4
  4385c0:	0affffd7 	beq	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4385c4:	e5973000 	ldr	r3, [r7]
  4385c8:	e1a00003 	mov	r0, r3
  4385cc:	e5933000 	ldr	r3, [r3]
  4385d0:	e1a0e00f 	mov	lr, pc
  4385d4:	e593f140 	ldr	pc, [r3, #320]
  4385d8:	e1540000 	cmp	r4, r0
  4385dc:	0affffd0 	beq	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4385e0:	e5943000 	ldr	r3, [r4]
  4385e4:	e1a00004 	mov	r0, r4
  4385e8:	e1a0e00f 	mov	lr, pc
  4385ec:	e593f098 	ldr	pc, [r3, #152]
  4385f0:	e3500000 	cmp	r0, #0	; 0x0
  4385f4:	1affffca 	bne	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4385f8:	e594304c 	ldr	r3, [r4, #76]
  4385fc:	e5933010 	ldr	r3, [r3, #16]
  438600:	e353000a 	cmp	r3, #10	; 0xa
  438604:	0a000131 	beq	438ad0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x648>
  438608:	e5943000 	ldr	r3, [r4]
  43860c:	e1a00004 	mov	r0, r4
  438610:	e1a0e00f 	mov	lr, pc
  438614:	e593f0b8 	ldr	pc, [r3, #184]
  438618:	e2503000 	subs	r3, r0, #0	; 0x0
  43861c:	0a000140 	beq	438b24 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x69c>
  438620:	e5933000 	ldr	r3, [r3]
  438624:	e1a0e00f 	mov	lr, pc
  438628:	e593f048 	ldr	pc, [r3, #72]
  43862c:	ed90ea05 	flds	s28, [r0, #20]
  438630:	edd0ca00 	flds	s25, [r0]
  438634:	ed90da01 	flds	s26, [r0, #4]
  438638:	edd0da02 	flds	s27, [r0, #8]
  43863c:	edd0ea03 	flds	s29, [r0, #12]
  438640:	ed90fa04 	flds	s30, [r0, #16]
  438644:	e5943000 	ldr	r3, [r4]
  438648:	e1a01004 	mov	r1, r4
  43864c:	e59d0034 	ldr	r0, [sp, #52]
  438650:	e1a0e00f 	mov	lr, pc
  438654:	e593f06c 	ldr	pc, [r3, #108]
  438658:	ed9d7a25 	flds	s14, [sp, #148]
  43865c:	edd57a01 	flds	s15, [r5, #4]
  438660:	ee777a67 	fsubs	s15, s14, s15
  438664:	edd56a00 	flds	s13, [r5]
  438668:	ed9d6a24 	flds	s12, [sp, #144]
  43866c:	ed957a02 	flds	s14, [r5, #8]
  438670:	e3000000 	movw	r0, #0	; 0x0
  438674:	e3440396 	movt	r0, #17302	; 0x4396
  438678:	ee677aa7 	fmuls	s15, s15, s15
  43867c:	ee766a66 	fsubs	s13, s12, s13
  438680:	ee467aa6 	fmacs	s15, s13, s13
  438684:	eddd6a26 	flds	s13, [sp, #152]
  438688:	ee367ac7 	fsubs	s14, s13, s14
  43868c:	ee477a07 	fmacs	s15, s14, s14
  438690:	ee878aaf 	fdivs	s16, s15, s31
  438694:	ee070a90 	fmsr	s15, r0
  438698:	eeb48ae7 	fcmpes	s16, s15
  43869c:	eef1fa10 	fmstat
  4386a0:	ceb08a67 	fcpysgt	s16, s15
  4386a4:	ca000003 	bgt	4386b8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x230>
  4386a8:	eef77a00 	fconsts	s15, #112
  4386ac:	eeb48a67 	fcmps	s16, s15
  4386b0:	eef1fa10 	fmstat
  4386b4:	4eb08a67 	fcpysmi	s16, s15
  4386b8:	e594304c 	ldr	r3, [r4, #76]
  4386bc:	e5933010 	ldr	r3, [r3, #16]
  4386c0:	e353000a 	cmp	r3, #10	; 0xa
  4386c4:	0a00017a 	beq	438cb4 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x82c>
  4386c8:	e7963009 	ldr	r3, [r6, r9]
  4386cc:	e5d33000 	ldrb	r3, [r3]
  4386d0:	e3530000 	cmp	r3, #0	; 0x0
  4386d4:	1a000162 	bne	438c64 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x7dc>
  4386d8:	eeb67a00 	fconsts	s14, #96
  4386dc:	ee7f7a0d 	fadds	s15, s30, s26
  4386e0:	ee678a87 	fmuls	s17, s15, s14
  4386e4:	ee7e7aac 	fadds	s15, s29, s25
  4386e8:	ee3dba68 	fsubs	s22, s26, s17
  4386ec:	ee279a87 	fmuls	s18, s15, s14
  4386f0:	ee6b7a0b 	fmuls	s15, s22, s22
  4386f4:	ee7e6a2d 	fadds	s13, s28, s27
  4386f8:	ee7caac9 	fsubs	s21, s25, s18
  4386fc:	ee669a87 	fmuls	s19, s13, s14
  438700:	ee4a7aaa 	fmacs	s15, s21, s21
  438704:	ee7dbae9 	fsubs	s23, s27, s19
  438708:	ee4b7aab 	fmacs	s15, s23, s23
  43870c:	eef57a40 	fcmpzs	s15
  438710:	eef1fa10 	fmstat
  438714:	1a000145 	bne	438c30 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x7a8>
  438718:	ee3faa68 	fsubs	s20, s30, s17
  43871c:	ee6a7a0a 	fmuls	s15, s20, s20
  438720:	ee3e9ac9 	fsubs	s18, s29, s18
  438724:	ee497a09 	fmacs	s15, s18, s18
  438728:	ee7e8a69 	fsubs	s17, s28, s19
  43872c:	ee487aa8 	fmacs	s15, s17, s17
  438730:	eef57a40 	fcmpzs	s15
  438734:	ee48ca2a 	fmacs	s25, s16, s21
  438738:	eef1fa10 	fmstat
  43873c:	ee08da0b 	fmacs	s26, s16, s22
  438740:	ee48da2b 	fmacs	s27, s16, s23
  438744:	1a000111 	bne	438b90 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x708>
  438748:	ee48ea09 	fmacs	s29, s16, s18
  43874c:	e7963009 	ldr	r3, [r6, r9]
  438750:	e5d33000 	ldrb	r3, [r3]
  438754:	e3530000 	cmp	r3, #0	; 0x0
  438758:	ee08ea88 	fmacs	s28, s17, s16
  43875c:	eeb09a6e 	fcpys	s18, s29
  438760:	ee08fa0a 	fmacs	s30, s16, s20
  438764:	1a00011d 	bne	438be0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x758>
  438768:	edd57a00 	flds	s15, [r5]
  43876c:	ed957a03 	flds	s14, [r5, #12]
  438770:	eef47ac7 	fcmpes	s15, s14
  438774:	ee376a67 	fsubs	s12, s14, s15
  438778:	eef1fa10 	fmstat
  43877c:	5a0000ed 	bpl	438b38 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x6b0>
  438780:	eef47ac9 	fcmpes	s15, s18
  438784:	eef1fa10 	fmstat
  438788:	caffff65 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  43878c:	eeb47aec 	fcmpes	s14, s25
  438790:	eef1fa10 	fmstat
  438794:	4affff62 	bmi	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438798:	eef47aec 	fcmpes	s15, s25
  43879c:	eef1fa10 	fmstat
  4387a0:	4a000153 	bmi	438cf4 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x86c>
  4387a4:	e3a02000 	mov	r2, #0	; 0x0
  4387a8:	ed5f6aa8 	flds	s13, [pc, #-672]
  4387ac:	eeb47ac9 	fcmpes	s14, s18
  4387b0:	eef1fa10 	fmstat
  4387b4:	da00014b 	ble	438ce8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x860>
  4387b8:	ee399a67 	fsubs	s18, s18, s15
  4387bc:	eec97a06 	fdivs	s15, s18, s12
  4387c0:	eeb77a00 	fconsts	s14, #112
  4387c4:	eef47ac7 	fcmpes	s15, s14
  4387c8:	eef1fa10 	fmstat
  4387cc:	53a03000 	movpl	r3, #0	; 0x0
  4387d0:	43a03001 	movmi	r3, #1	; 0x1
  4387d4:	eeb77a00 	fconsts	s14, #112
  4387d8:	e3520000 	cmp	r2, #0	; 0x0
  4387dc:	0ef06a4c 	fcpyseq	s13, s24
  4387e0:	e3530000 	cmp	r3, #0	; 0x0
  4387e4:	0ef07a47 	fcpyseq	s15, s14
  4387e8:	eef46ae7 	fcmpes	s13, s15
  4387ec:	eef1fa10 	fmstat
  4387f0:	caffff4b 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4387f4:	ed957a01 	flds	s14, [r5, #4]
  4387f8:	ed955a04 	flds	s10, [r5, #16]
  4387fc:	eeb47ac5 	fcmpes	s14, s10
  438800:	ee755a47 	fsubs	s11, s10, s14
  438804:	eef1fa10 	fmstat
  438808:	5a00008c 	bpl	438a40 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x5b8>
  43880c:	eeb47acf 	fcmpes	s14, s30
  438810:	eef1fa10 	fmstat
  438814:	caffff42 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438818:	eeb45acd 	fcmpes	s10, s26
  43881c:	eef1fa10 	fmstat
  438820:	4affff3f 	bmi	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438824:	eeb47acd 	fcmpes	s14, s26
  438828:	eef1fa10 	fmstat
  43882c:	4e3dda47 	fsubsmi	s26, s26, s14
  438830:	5d5f4aca 	fldspl	s9, [pc, #-808]
  438834:	eeb45acf 	fcmpes	s10, s30
  438838:	4ecd4a25 	fdivsmi	s9, s26, s11
  43883c:	eef1fa10 	fmstat
  438840:	ce3ffa47 	fsubsgt	s30, s30, s14
  438844:	ce8f7a25 	fdivsgt	s14, s30, s11
  438848:	da00008c 	ble	438a80 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x5f8>
  43884c:	eef44a66 	fcmps	s9, s13
  438850:	eef1fa10 	fmstat
  438854:	eeb47a67 	fcmps	s14, s15
  438858:	cef06a64 	fcpysgt	s13, s9
  43885c:	eef1fa10 	fmstat
  438860:	4ef07a47 	fcpysmi	s15, s14
  438864:	eef46ae7 	fcmpes	s13, s15
  438868:	eef1fa10 	fmstat
  43886c:	caffff2c 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438870:	ed955a02 	flds	s10, [r5, #8]
  438874:	edd54a05 	flds	s9, [r5, #20]
  438878:	eeb45ae4 	fcmpes	s10, s9
  43887c:	ee347ac5 	fsubs	s14, s9, s10
  438880:	eef1fa10 	fmstat
  438884:	5a00007f 	bpl	438a88 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x600>
  438888:	eeb45ace 	fcmpes	s10, s28
  43888c:	eef1fa10 	fmstat
  438890:	caffff23 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438894:	eef44aed 	fcmpes	s9, s27
  438898:	eef1fa10 	fmstat
  43889c:	4affff20 	bmi	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4388a0:	eeb45aed 	fcmpes	s10, s27
  4388a4:	eef1fa10 	fmstat
  4388a8:	4e7ddac5 	fsubsmi	s27, s27, s10
  4388ac:	5d1f4ae9 	fldspl	s8, [pc, #-932]
  4388b0:	eef44ace 	fcmpes	s9, s28
  4388b4:	4e8d4a87 	fdivsmi	s8, s27, s14
  4388b8:	eef1fa10 	fmstat
  4388bc:	ce3e5a45 	fsubsgt	s10, s28, s10
  4388c0:	ce855a07 	fdivsgt	s10, s10, s14
  4388c4:	da00007f 	ble	438ac8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x640>
  4388c8:	eeb44a66 	fcmps	s8, s13
  4388cc:	eef1fa10 	fmstat
  4388d0:	eeb45a67 	fcmps	s10, s15
  4388d4:	cef06a44 	fcpysgt	s13, s8
  4388d8:	eef1fa10 	fmstat
  4388dc:	4ef07a45 	fcpysmi	s15, s10
  4388e0:	eef46ae7 	fcmpes	s13, s15
  4388e4:	eef1fa10 	fmstat
  4388e8:	caffff0d 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  4388ec:	e796700a 	ldr	r7, [r6, sl]
  4388f0:	e3a0c001 	mov	ip, #1	; 0x1
  4388f4:	e1a0300c 	mov	r3, ip
  4388f8:	e1a01005 	mov	r1, r5
  4388fc:	e28d206c 	add	r2, sp, #108	; 0x6c
  438900:	e3a08000 	mov	r8, #0	; 0x0
  438904:	e5970000 	ldr	r0, [r7]
  438908:	e28de084 	add	lr, sp, #132	; 0x84
  43890c:	ed8d6a1b 	fsts	s12, [sp, #108]
  438910:	e58de00c 	str	lr, [sp, #12]
  438914:	edcd5a1c 	fsts	s11, [sp, #112]
  438918:	e28de078 	add	lr, sp, #120	; 0x78
  43891c:	ed8d7a1d 	fsts	s14, [sp, #116]
  438920:	e58de010 	str	lr, [sp, #16]
  438924:	e58d8018 	str	r8, [sp, #24]
  438928:	e28de09c 	add	lr, sp, #156	; 0x9c
  43892c:	ed8dca21 	fsts	s24, [sp, #132]
  438930:	e58de014 	str	lr, [sp, #20]
  438934:	ed8dca22 	fsts	s24, [sp, #136]
  438938:	ed8dca23 	fsts	s24, [sp, #140]
  43893c:	ed8dca1e 	fsts	s24, [sp, #120]
  438940:	ed8dca1f 	fsts	s24, [sp, #124]
  438944:	ed8dca20 	fsts	s24, [sp, #128]
  438948:	e58d809c 	str	r8, [sp, #156]
  43894c:	e58dc000 	str	ip, [sp]
  438950:	e98d1100 	stmib	sp, {r8, ip}
  438954:	ebfe501e 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  438958:	e59d309c 	ldr	r3, [sp, #156]
  43895c:	e1530008 	cmp	r3, r8
  438960:	0a000032 	beq	438a30 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x5a8>
  438964:	e5942000 	ldr	r2, [r4]
  438968:	e1a00004 	mov	r0, r4
  43896c:	e5938020 	ldr	r8, [r3, #32]
  438970:	e1a0e00f 	mov	lr, pc
  438974:	e592f08c 	ldr	pc, [r2, #140]
  438978:	e1580000 	cmp	r8, r0
  43897c:	0a00002b 	beq	438a30 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x5a8>
  438980:	e5973000 	ldr	r3, [r7]
  438984:	e28d0060 	add	r0, sp, #96	; 0x60
  438988:	e1a01003 	mov	r1, r3
  43898c:	e5933000 	ldr	r3, [r3]
  438990:	e1a0e00f 	mov	lr, pc
  438994:	e593f06c 	ldr	pc, [r3, #108]
  438998:	ed9d7a22 	flds	s14, [sp, #136]
  43899c:	eddd7a19 	flds	s15, [sp, #100]
  4389a0:	ee777a67 	fsubs	s15, s14, s15
  4389a4:	ed9d7a21 	flds	s14, [sp, #132]
  4389a8:	e28d0054 	add	r0, sp, #84	; 0x54
  4389ac:	e1a01004 	mov	r1, r4
  4389b0:	e5943000 	ldr	r3, [r4]
  4389b4:	ee278aa7 	fmuls	s16, s15, s15
  4389b8:	eddd7a18 	flds	s15, [sp, #96]
  4389bc:	ee777a67 	fsubs	s15, s14, s15
  4389c0:	ed9d7a23 	flds	s14, [sp, #140]
  4389c4:	ee078aa7 	fmacs	s16, s15, s15
  4389c8:	eddd7a1a 	flds	s15, [sp, #104]
  4389cc:	ee777a67 	fsubs	s15, s14, s15
  4389d0:	ee078aa7 	fmacs	s16, s15, s15
  4389d4:	e1a0e00f 	mov	lr, pc
  4389d8:	e593f06c 	ldr	pc, [r3, #108]
  4389dc:	e5973000 	ldr	r3, [r7]
  4389e0:	e28d0048 	add	r0, sp, #72	; 0x48
  4389e4:	e1a01003 	mov	r1, r3
  4389e8:	e5933000 	ldr	r3, [r3]
  4389ec:	e1a0e00f 	mov	lr, pc
  4389f0:	e593f06c 	ldr	pc, [r3, #108]
  4389f4:	ed9d7a16 	flds	s14, [sp, #88]
  4389f8:	eddd7a13 	flds	s15, [sp, #76]
  4389fc:	eddd6a15 	flds	s13, [sp, #84]
  438a00:	ee777a67 	fsubs	s15, s14, s15
  438a04:	ed9d7a12 	flds	s14, [sp, #72]
  438a08:	ee677aa7 	fmuls	s15, s15, s15
  438a0c:	ee367ac7 	fsubs	s14, s13, s14
  438a10:	eddd6a17 	flds	s13, [sp, #92]
  438a14:	ee477a07 	fmacs	s15, s14, s14
  438a18:	ed9d7a14 	flds	s14, [sp, #80]
  438a1c:	ee367ac7 	fsubs	s14, s13, s14
  438a20:	ee477a07 	fmacs	s15, s14, s14
  438a24:	eeb48ae7 	fcmpes	s16, s15
  438a28:	eef1fa10 	fmstat
  438a2c:	bafffebc 	blt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438a30:	e1a00004 	mov	r0, r4
  438a34:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  438a38:	ecbd8b10 	vldmia	sp!, {d8-d15}
  438a3c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  438a40:	eeb45acf 	fcmpes	s10, s30
  438a44:	eef1fa10 	fmstat
  438a48:	cafffeb5 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438a4c:	eeb47acd 	fcmpes	s14, s26
  438a50:	eef1fa10 	fmstat
  438a54:	4afffeb2 	bmi	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438a58:	eeb47acf 	fcmpes	s14, s30
  438a5c:	eef1fa10 	fmstat
  438a60:	ce3ffa47 	fsubsgt	s30, s30, s14
  438a64:	dddf4ab0 	fldsle	s9, [pc, #704]
  438a68:	eeb45acd 	fcmpes	s10, s26
  438a6c:	cecf4a25 	fdivsgt	s9, s30, s11
  438a70:	eef1fa10 	fmstat
  438a74:	4e3dda47 	fsubsmi	s26, s26, s14
  438a78:	4e8d7a25 	fdivsmi	s14, s26, s11
  438a7c:	4affff72 	bmi	43884c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x3c4>
  438a80:	eeb77a00 	fconsts	s14, #112
  438a84:	eaffff70 	b	43884c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x3c4>
  438a88:	eef44ace 	fcmpes	s9, s28
  438a8c:	eef1fa10 	fmstat
  438a90:	cafffea3 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438a94:	eeb45aed 	fcmpes	s10, s27
  438a98:	eef1fa10 	fmstat
  438a9c:	4afffea0 	bmi	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438aa0:	eeb45ace 	fcmpes	s10, s28
  438aa4:	eef1fa10 	fmstat
  438aa8:	ce3eea45 	fsubsgt	s28, s28, s10
  438aac:	dd9f4a9e 	fldsle	s8, [pc, #632]
  438ab0:	eef44aed 	fcmpes	s9, s27
  438ab4:	ce8e4a07 	fdivsgt	s8, s28, s14
  438ab8:	eef1fa10 	fmstat
  438abc:	4e3d5ac5 	fsubsmi	s10, s27, s10
  438ac0:	4e855a07 	fdivsmi	s10, s10, s14
  438ac4:	4affff7f 	bmi	4388c8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x440>
  438ac8:	eeb75a00 	fconsts	s10, #112
  438acc:	eaffff7d 	b	4388c8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x440>
  438ad0:	e5943884 	ldr	r3, [r4, #2180]
  438ad4:	e3530000 	cmp	r3, #0	; 0x0
  438ad8:	0afffeca 	beq	438608 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x180>
  438adc:	e30038b8 	movw	r3, #2232	; 0x8b8
  438ae0:	e18400d3 	ldrd	r0, [r4, r3]
  438ae4:	e1a02000 	mov	r2, r0
  438ae8:	e3a00c01 	mov	r0, #256	; 0x100
  438aec:	e0022000 	and	r2, r2, r0
  438af0:	e1a03001 	mov	r3, r1
  438af4:	e3520c01 	cmp	r2, #256	; 0x100
  438af8:	e3a01000 	mov	r1, #0	; 0x0
  438afc:	e0033001 	and	r3, r3, r1
  438b00:	1afffec0 	bne	438608 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x180>
  438b04:	e3530000 	cmp	r3, #0	; 0x0
  438b08:	0afffe85 	beq	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438b0c:	e5943000 	ldr	r3, [r4]
  438b10:	e1a00004 	mov	r0, r4
  438b14:	e1a0e00f 	mov	lr, pc
  438b18:	e593f0b8 	ldr	pc, [r3, #184]
  438b1c:	e2503000 	subs	r3, r0, #0	; 0x0
  438b20:	1afffebe 	bne	438620 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x198>
  438b24:	e5943000 	ldr	r3, [r4]
  438b28:	e1a00004 	mov	r0, r4
  438b2c:	e1a0e00f 	mov	lr, pc
  438b30:	e593f0bc 	ldr	pc, [r3, #188]
  438b34:	eafffebc 	b	43862c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x1a4>
  438b38:	eeb47ac9 	fcmpes	s14, s18
  438b3c:	eef1fa10 	fmstat
  438b40:	cafffe77 	bgt	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438b44:	eef47aec 	fcmpes	s15, s25
  438b48:	eef1fa10 	fmstat
  438b4c:	4afffe74 	bmi	438524 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9c>
  438b50:	eef47ac9 	fcmpes	s15, s18
  438b54:	eef1fa10 	fmstat
  438b58:	ca00006c 	bgt	438d10 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x888>
  438b5c:	e3a02000 	mov	r2, #0	; 0x0
  438b60:	eddf6a71 	flds	s13, [pc, #452]
  438b64:	eeb47aec 	fcmpes	s14, s25
  438b68:	eef1fa10 	fmstat
  438b6c:	5a00005d 	bpl	438ce8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x860>
  438b70:	ee7ccae7 	fsubs	s25, s25, s15
  438b74:	eecc7a86 	fdivs	s15, s25, s12
  438b78:	eeb77a00 	fconsts	s14, #112
  438b7c:	eef47ac7 	fcmpes	s15, s14
  438b80:	eef1fa10 	fmstat
  438b84:	53a03000 	movpl	r3, #0	; 0x0
  438b88:	43a03001 	movmi	r3, #1	; 0x1
  438b8c:	eaffff10 	b	4387d4 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x34c>
  438b90:	eeb17ae7 	fsqrts	s14, s15
  438b94:	eeb47a47 	fcmps	s14, s14
  438b98:	eef1fa10 	fmstat
  438b9c:	0a000002 	beq	438bac <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x724>
  438ba0:	ee170a90 	fmrs	r0, s15
  438ba4:	ebfcdf1f 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  438ba8:	ee070a10 	fmsr	s14, r0
  438bac:	eef77a00 	fconsts	s15, #112
  438bb0:	e7963009 	ldr	r3, [r6, r9]
  438bb4:	e5d33000 	ldrb	r3, [r3]
  438bb8:	e3530000 	cmp	r3, #0	; 0x0
  438bbc:	eec77a87 	fdivs	s15, s15, s14
  438bc0:	ee299a27 	fmuls	s18, s18, s15
  438bc4:	ee48ea09 	fmacs	s29, s16, s18
  438bc8:	ee688aa7 	fmuls	s17, s17, s15
  438bcc:	ee2aaa27 	fmuls	s20, s20, s15
  438bd0:	ee08ea88 	fmacs	s28, s17, s16
  438bd4:	eeb09a6e 	fcpys	s18, s29
  438bd8:	ee08fa0a 	fmacs	s30, s16, s20
  438bdc:	0afffee1 	beq	438768 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2e0>
  438be0:	e59d3038 	ldr	r3, [sp, #56]
  438be4:	e7968003 	ldr	r8, [r6, r3]
  438be8:	e5987004 	ldr	r7, [r8, #4]
  438bec:	e5983008 	ldr	r3, [r8, #8]
  438bf0:	e1570003 	cmp	r7, r3
  438bf4:	0a0000df 	beq	438f78 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xaf0>
  438bf8:	e3570000 	cmp	r7, #0	; 0x0
  438bfc:	0a000006 	beq	438c1c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x794>
  438c00:	ed87ea05 	fsts	s28, [r7, #20]
  438c04:	edc7ca00 	fsts	s25, [r7]
  438c08:	ed87da01 	fsts	s26, [r7, #4]
  438c0c:	edc7da02 	fsts	s27, [r7, #8]
  438c10:	edc7ea03 	fsts	s29, [r7, #12]
  438c14:	ed87fa04 	fsts	s30, [r7, #16]
  438c18:	e5987004 	ldr	r7, [r8, #4]
  438c1c:	e59d0038 	ldr	r0, [sp, #56]
  438c20:	e2877018 	add	r7, r7, #24	; 0x18
  438c24:	e7963000 	ldr	r3, [r6, r0]
  438c28:	e5837004 	str	r7, [r3, #4]
  438c2c:	eafffecd 	b	438768 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2e0>
  438c30:	eeb17ae7 	fsqrts	s14, s15
  438c34:	eeb47a47 	fcmps	s14, s14
  438c38:	eef1fa10 	fmstat
  438c3c:	0a000002 	beq	438c4c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x7c4>
  438c40:	ee170a90 	fmrs	r0, s15
  438c44:	ebfcdef7 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  438c48:	ee070a10 	fmsr	s14, r0
  438c4c:	eef77a00 	fconsts	s15, #112
  438c50:	eec77a87 	fdivs	s15, s15, s14
  438c54:	ee6bbaa7 	fmuls	s23, s23, s15
  438c58:	ee6aaaa7 	fmuls	s21, s21, s15
  438c5c:	ee2bba27 	fmuls	s22, s22, s15
  438c60:	eafffeac 	b	438718 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x290>
  438c64:	e59d203c 	ldr	r2, [sp, #60]
  438c68:	e7968002 	ldr	r8, [r6, r2]
  438c6c:	e5987004 	ldr	r7, [r8, #4]
  438c70:	e5983008 	ldr	r3, [r8, #8]
  438c74:	e1570003 	cmp	r7, r3
  438c78:	0a00002e 	beq	438d38 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x8b0>
  438c7c:	e3570000 	cmp	r7, #0	; 0x0
  438c80:	0a000006 	beq	438ca0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x818>
  438c84:	ed87ea05 	fsts	s28, [r7, #20]
  438c88:	edc7ca00 	fsts	s25, [r7]
  438c8c:	ed87da01 	fsts	s26, [r7, #4]
  438c90:	edc7da02 	fsts	s27, [r7, #8]
  438c94:	edc7ea03 	fsts	s29, [r7, #12]
  438c98:	ed87fa04 	fsts	s30, [r7, #16]
  438c9c:	e5987004 	ldr	r7, [r8, #4]
  438ca0:	e59d003c 	ldr	r0, [sp, #60]
  438ca4:	e2877018 	add	r7, r7, #24	; 0x18
  438ca8:	e7963000 	ldr	r3, [r6, r0]
  438cac:	e5837004 	str	r7, [r3, #4]
  438cb0:	eafffe88 	b	4386d8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x250>
  438cb4:	e796300a 	ldr	r3, [r6, sl]
  438cb8:	e5932000 	ldr	r2, [r3]
  438cbc:	e30038b8 	movw	r3, #2232	; 0x8b8
  438cc0:	e18200d3 	ldrd	r0, [r2, r3]
  438cc4:	e1a02000 	mov	r2, r0
  438cc8:	e1a03001 	mov	r3, r1
  438ccc:	e3a00001 	mov	r0, #1	; 0x1
  438cd0:	e3a01000 	mov	r1, #0	; 0x0
  438cd4:	e0022000 	and	r2, r2, r0
  438cd8:	e0033001 	and	r3, r3, r1
  438cdc:	e1921003 	orrs	r1, r2, r3
  438ce0:	1e388a08 	faddsne	s16, s16, s16
  438ce4:	eafffe77 	b	4386c8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x240>
  438ce8:	e3a03000 	mov	r3, #0	; 0x0
  438cec:	eef77a00 	fconsts	s15, #112
  438cf0:	eafffeb7 	b	4387d4 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x34c>
  438cf4:	ee7ccae7 	fsubs	s25, s25, s15
  438cf8:	eecc6a86 	fdivs	s13, s25, s12
  438cfc:	eef56ac0 	fcmpezs	s13
  438d00:	eef1fa10 	fmstat
  438d04:	d3a02000 	movle	r2, #0	; 0x0
  438d08:	c3a02001 	movgt	r2, #1	; 0x1
  438d0c:	eafffea6 	b	4387ac <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x324>
  438d10:	ee399a67 	fsubs	s18, s18, s15
  438d14:	eec96a06 	fdivs	s13, s18, s12
  438d18:	eef56ac0 	fcmpezs	s13
  438d1c:	eef1fa10 	fmstat
  438d20:	d3a02000 	movle	r2, #0	; 0x0
  438d24:	c3a02001 	movgt	r2, #1	; 0x1
  438d28:	eaffff8d 	b	438b64 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x6dc>
  438d2c:	00000000 	.word	0x00000000
  438d30:	008f0c98 	.word	0x008f0c98
  438d34:	008f0c8c 	.word	0x008f0c8c
  438d38:	e1a00008 	mov	r0, r8
  438d3c:	e30a2aaa 	movw	r2, #43690	; 0xaaaa
  438d40:	e58d202c 	str	r2, [sp, #44]
  438d44:	eb006867 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438d48:	e59d202c 	ldr	r2, [sp, #44]
  438d4c:	e3402aaa 	movt	r2, #2730	; 0xaaa
  438d50:	e1500002 	cmp	r0, r2
  438d54:	0a00012c 	beq	43920c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xd84>
  438d58:	e1a00008 	mov	r0, r8
  438d5c:	e58d202c 	str	r2, [sp, #44]
  438d60:	eb006860 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438d64:	e1a01000 	mov	r1, r0
  438d68:	e1a00008 	mov	r0, r8
  438d6c:	e58d1030 	str	r1, [sp, #48]
  438d70:	eb00685c 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438d74:	e59d1030 	ldr	r1, [sp, #48]
  438d78:	e3500000 	cmp	r0, #0	; 0x0
  438d7c:	11a03000 	movne	r3, r0
  438d80:	03a03001 	moveq	r3, #1	; 0x1
  438d84:	e1a00008 	mov	r0, r8
  438d88:	e0838001 	add	r8, r3, r1
  438d8c:	eb006855 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438d90:	e59d202c 	ldr	r2, [sp, #44]
  438d94:	e1580000 	cmp	r8, r0
  438d98:	31a0c002 	movcc	ip, r2
  438d9c:	3a000002 	bcc	438dac <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x924>
  438da0:	e1580002 	cmp	r8, r2
  438da4:	31a0c008 	movcc	ip, r8
  438da8:	21a0c002 	movcs	ip, r2
  438dac:	e59d103c 	ldr	r1, [sp, #60]
  438db0:	e35c0000 	cmp	ip, #0	; 0x0
  438db4:	01a0800c 	moveq	r8, ip
  438db8:	e7963001 	ldr	r3, [r6, r1]
  438dbc:	e5932000 	ldr	r2, [r3]
  438dc0:	e0622007 	rsb	r2, r2, r7
  438dc4:	e1a021c2 	asr	r2, r2, #3
  438dc8:	e0823102 	add	r3, r2, r2, lsl #2
  438dcc:	e0833203 	add	r3, r3, r3, lsl #4
  438dd0:	e0833403 	add	r3, r3, r3, lsl #8
  438dd4:	e0833803 	add	r3, r3, r3, lsl #16
  438dd8:	e0823083 	add	r3, r2, r3, lsl #1
  438ddc:	1a0000fe 	bne	4391dc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xd54>
  438de0:	e0832083 	add	r2, r3, r3, lsl #1
  438de4:	e0983182 	adds	r3, r8, r2, lsl #3
  438de8:	0a000006 	beq	438e08 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x980>
  438dec:	ee1c0a90 	fmrs	r0, s25
  438df0:	e7880182 	str	r0, [r8, r2, lsl #3]
  438df4:	ed83ea05 	fsts	s28, [r3, #20]
  438df8:	ed83da01 	fsts	s26, [r3, #4]
  438dfc:	edc3da02 	fsts	s27, [r3, #8]
  438e00:	edc3ea03 	fsts	s29, [r3, #12]
  438e04:	ed83fa04 	fsts	s30, [r3, #16]
  438e08:	e59d103c 	ldr	r1, [sp, #60]
  438e0c:	e7963001 	ldr	r3, [r6, r1]
  438e10:	e5931000 	ldr	r1, [r3]
  438e14:	e1570001 	cmp	r7, r1
  438e18:	01a03008 	moveq	r3, r8
  438e1c:	0a00001e 	beq	438e9c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xa14>
  438e20:	e1a02001 	mov	r2, r1
  438e24:	e1a03008 	mov	r3, r8
  438e28:	e3530000 	cmp	r3, #0	; 0x0
  438e2c:	0a00000b 	beq	438e60 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9d8>
  438e30:	edd27a00 	flds	s15, [r2]
  438e34:	edc37a00 	fsts	s15, [r3]
  438e38:	edd27a01 	flds	s15, [r2, #4]
  438e3c:	edc37a01 	fsts	s15, [r3, #4]
  438e40:	edd27a02 	flds	s15, [r2, #8]
  438e44:	edc37a02 	fsts	s15, [r3, #8]
  438e48:	edd27a03 	flds	s15, [r2, #12]
  438e4c:	edc37a03 	fsts	s15, [r3, #12]
  438e50:	edd27a04 	flds	s15, [r2, #16]
  438e54:	edc37a04 	fsts	s15, [r3, #16]
  438e58:	edd27a05 	flds	s15, [r2, #20]
  438e5c:	edc37a05 	fsts	s15, [r3, #20]
  438e60:	e2822018 	add	r2, r2, #24	; 0x18
  438e64:	e2833018 	add	r3, r3, #24	; 0x18
  438e68:	e1570002 	cmp	r7, r2
  438e6c:	1affffed 	bne	438e28 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x9a0>
  438e70:	e2813018 	add	r3, r1, #24	; 0x18
  438e74:	e59d2040 	ldr	r2, [sp, #64]
  438e78:	e0633007 	rsb	r3, r3, r7
  438e7c:	e1a031a3 	lsr	r3, r3, #3
  438e80:	e0030392 	mul	r3, r2, r3
  438e84:	e3c3320e 	bic	r3, r3, #-536870912	; 0xe0000000
  438e88:	e2833001 	add	r3, r3, #1	; 0x1
  438e8c:	e0833083 	add	r3, r3, r3, lsl #1
  438e90:	e1a03183 	lsl	r3, r3, #3
  438e94:	e0817003 	add	r7, r1, r3
  438e98:	e0883003 	add	r3, r8, r3
  438e9c:	e59d003c 	ldr	r0, [sp, #60]
  438ea0:	e2833018 	add	r3, r3, #24	; 0x18
  438ea4:	e58d3044 	str	r3, [sp, #68]
  438ea8:	e7962000 	ldr	r2, [r6, r0]
  438eac:	e5921004 	ldr	r1, [r2, #4]
  438eb0:	e1510007 	cmp	r1, r7
  438eb4:	0a00001e 	beq	438f34 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xaac>
  438eb8:	e1a02007 	mov	r2, r7
  438ebc:	e3530000 	cmp	r3, #0	; 0x0
  438ec0:	0a00000b 	beq	438ef4 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xa6c>
  438ec4:	edd27a00 	flds	s15, [r2]
  438ec8:	edc37a00 	fsts	s15, [r3]
  438ecc:	edd27a01 	flds	s15, [r2, #4]
  438ed0:	edc37a01 	fsts	s15, [r3, #4]
  438ed4:	edd27a02 	flds	s15, [r2, #8]
  438ed8:	edc37a02 	fsts	s15, [r3, #8]
  438edc:	edd27a03 	flds	s15, [r2, #12]
  438ee0:	edc37a03 	fsts	s15, [r3, #12]
  438ee4:	edd27a04 	flds	s15, [r2, #16]
  438ee8:	edc37a04 	fsts	s15, [r3, #16]
  438eec:	edd27a05 	flds	s15, [r2, #20]
  438ef0:	edc37a05 	fsts	s15, [r3, #20]
  438ef4:	e2822018 	add	r2, r2, #24	; 0x18
  438ef8:	e2833018 	add	r3, r3, #24	; 0x18
  438efc:	e1510002 	cmp	r1, r2
  438f00:	1affffed 	bne	438ebc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xa34>
  438f04:	e2877018 	add	r7, r7, #24	; 0x18
  438f08:	e59d003c 	ldr	r0, [sp, #60]
  438f0c:	e0673001 	rsb	r3, r7, r1
  438f10:	e59d1040 	ldr	r1, [sp, #64]
  438f14:	e59d2044 	ldr	r2, [sp, #68]
  438f18:	e1a031a3 	lsr	r3, r3, #3
  438f1c:	e0030391 	mul	r3, r1, r3
  438f20:	e3c3320e 	bic	r3, r3, #-536870912	; 0xe0000000
  438f24:	e2833001 	add	r3, r3, #1	; 0x1
  438f28:	e0833083 	add	r3, r3, r3, lsl #1
  438f2c:	e0822183 	add	r2, r2, r3, lsl #3
  438f30:	e58d2044 	str	r2, [sp, #68]
  438f34:	e7963000 	ldr	r3, [r6, r0]
  438f38:	e5930000 	ldr	r0, [r3]
  438f3c:	e3500000 	cmp	r0, #0	; 0x0
  438f40:	0a000003 	beq	438f54 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xacc>
  438f44:	e3a01000 	mov	r1, #0	; 0x0
  438f48:	e58dc02c 	str	ip, [sp, #44]
  438f4c:	ebfd4d0b 	bl	38c380 <_Z10CustomFreePvi>
  438f50:	e59dc02c 	ldr	ip, [sp, #44]
  438f54:	e59d103c 	ldr	r1, [sp, #60]
  438f58:	e08cc08c 	add	ip, ip, ip, lsl #1
  438f5c:	e088218c 	add	r2, r8, ip, lsl #3
  438f60:	e7963001 	ldr	r3, [r6, r1]
  438f64:	e5832008 	str	r2, [r3, #8]
  438f68:	e59d2044 	ldr	r2, [sp, #68]
  438f6c:	e5838000 	str	r8, [r3]
  438f70:	e5832004 	str	r2, [r3, #4]
  438f74:	eafffdd7 	b	4386d8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x250>
  438f78:	e1a00008 	mov	r0, r8
  438f7c:	e30a2aaa 	movw	r2, #43690	; 0xaaaa
  438f80:	e58d202c 	str	r2, [sp, #44]
  438f84:	eb0067d7 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438f88:	e59d202c 	ldr	r2, [sp, #44]
  438f8c:	e3402aaa 	movt	r2, #2730	; 0xaaa
  438f90:	e1500002 	cmp	r0, r2
  438f94:	0a000099 	beq	439200 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xd78>
  438f98:	e1a00008 	mov	r0, r8
  438f9c:	e58d202c 	str	r2, [sp, #44]
  438fa0:	eb0067d0 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438fa4:	e1a01000 	mov	r1, r0
  438fa8:	e1a00008 	mov	r0, r8
  438fac:	e58d1030 	str	r1, [sp, #48]
  438fb0:	eb0067cc 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438fb4:	e59d1030 	ldr	r1, [sp, #48]
  438fb8:	e3500000 	cmp	r0, #0	; 0x0
  438fbc:	11a03000 	movne	r3, r0
  438fc0:	03a03001 	moveq	r3, #1	; 0x1
  438fc4:	e1a00008 	mov	r0, r8
  438fc8:	e0838001 	add	r8, r3, r1
  438fcc:	eb0067c5 	bl	452ee8 <_ZNKSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EE4sizeEv>
  438fd0:	e59d202c 	ldr	r2, [sp, #44]
  438fd4:	e1580000 	cmp	r8, r0
  438fd8:	31a0c002 	movcc	ip, r2
  438fdc:	3a000002 	bcc	438fec <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xb64>
  438fe0:	e1580002 	cmp	r8, r2
  438fe4:	31a0c008 	movcc	ip, r8
  438fe8:	21a0c002 	movcs	ip, r2
  438fec:	e59d1038 	ldr	r1, [sp, #56]
  438ff0:	e35c0000 	cmp	ip, #0	; 0x0
  438ff4:	01a0800c 	moveq	r8, ip
  438ff8:	e7963001 	ldr	r3, [r6, r1]
  438ffc:	e5932000 	ldr	r2, [r3]
  439000:	e0622007 	rsb	r2, r2, r7
  439004:	e1a021c2 	asr	r2, r2, #3
  439008:	e0823102 	add	r3, r2, r2, lsl #2
  43900c:	e0833203 	add	r3, r3, r3, lsl #4
  439010:	e0833403 	add	r3, r3, r3, lsl #8
  439014:	e0833803 	add	r3, r3, r3, lsl #16
  439018:	e0823083 	add	r3, r2, r3, lsl #1
  43901c:	1a000065 	bne	4391b8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xd30>
  439020:	e0832083 	add	r2, r3, r3, lsl #1
  439024:	e0983182 	adds	r3, r8, r2, lsl #3
  439028:	0a000006 	beq	439048 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xbc0>
  43902c:	ee1c0a90 	fmrs	r0, s25
  439030:	e7880182 	str	r0, [r8, r2, lsl #3]
  439034:	ed83ea05 	fsts	s28, [r3, #20]
  439038:	ed83da01 	fsts	s26, [r3, #4]
  43903c:	edc3da02 	fsts	s27, [r3, #8]
  439040:	ed839a03 	fsts	s18, [r3, #12]
  439044:	ed83fa04 	fsts	s30, [r3, #16]
  439048:	e59d1038 	ldr	r1, [sp, #56]
  43904c:	e7963001 	ldr	r3, [r6, r1]
  439050:	e5931000 	ldr	r1, [r3]
  439054:	e1570001 	cmp	r7, r1
  439058:	01a03008 	moveq	r3, r8
  43905c:	0a00001e 	beq	4390dc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xc54>
  439060:	e1a02001 	mov	r2, r1
  439064:	e1a03008 	mov	r3, r8
  439068:	e3530000 	cmp	r3, #0	; 0x0
  43906c:	0a00000b 	beq	4390a0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xc18>
  439070:	edd27a00 	flds	s15, [r2]
  439074:	edc37a00 	fsts	s15, [r3]
  439078:	edd27a01 	flds	s15, [r2, #4]
  43907c:	edc37a01 	fsts	s15, [r3, #4]
  439080:	edd27a02 	flds	s15, [r2, #8]
  439084:	edc37a02 	fsts	s15, [r3, #8]
  439088:	edd27a03 	flds	s15, [r2, #12]
  43908c:	edc37a03 	fsts	s15, [r3, #12]
  439090:	edd27a04 	flds	s15, [r2, #16]
  439094:	edc37a04 	fsts	s15, [r3, #16]
  439098:	edd27a05 	flds	s15, [r2, #20]
  43909c:	edc37a05 	fsts	s15, [r3, #20]
  4390a0:	e2822018 	add	r2, r2, #24	; 0x18
  4390a4:	e2833018 	add	r3, r3, #24	; 0x18
  4390a8:	e1570002 	cmp	r7, r2
  4390ac:	1affffed 	bne	439068 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xbe0>
  4390b0:	e2813018 	add	r3, r1, #24	; 0x18
  4390b4:	e59d2040 	ldr	r2, [sp, #64]
  4390b8:	e0633007 	rsb	r3, r3, r7
  4390bc:	e1a031a3 	lsr	r3, r3, #3
  4390c0:	e0030392 	mul	r3, r2, r3
  4390c4:	e3c3320e 	bic	r3, r3, #-536870912	; 0xe0000000
  4390c8:	e2833001 	add	r3, r3, #1	; 0x1
  4390cc:	e0833083 	add	r3, r3, r3, lsl #1
  4390d0:	e1a03183 	lsl	r3, r3, #3
  4390d4:	e0817003 	add	r7, r1, r3
  4390d8:	e0883003 	add	r3, r8, r3
  4390dc:	e59d0038 	ldr	r0, [sp, #56]
  4390e0:	e2833018 	add	r3, r3, #24	; 0x18
  4390e4:	e58d3044 	str	r3, [sp, #68]
  4390e8:	e7962000 	ldr	r2, [r6, r0]
  4390ec:	e5921004 	ldr	r1, [r2, #4]
  4390f0:	e1510007 	cmp	r1, r7
  4390f4:	0a00001e 	beq	439174 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xcec>
  4390f8:	e1a02007 	mov	r2, r7
  4390fc:	e3530000 	cmp	r3, #0	; 0x0
  439100:	0a00000b 	beq	439134 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xcac>
  439104:	edd27a00 	flds	s15, [r2]
  439108:	edc37a00 	fsts	s15, [r3]
  43910c:	edd27a01 	flds	s15, [r2, #4]
  439110:	edc37a01 	fsts	s15, [r3, #4]
  439114:	edd27a02 	flds	s15, [r2, #8]
  439118:	edc37a02 	fsts	s15, [r3, #8]
  43911c:	edd27a03 	flds	s15, [r2, #12]
  439120:	edc37a03 	fsts	s15, [r3, #12]
  439124:	edd27a04 	flds	s15, [r2, #16]
  439128:	edc37a04 	fsts	s15, [r3, #16]
  43912c:	edd27a05 	flds	s15, [r2, #20]
  439130:	edc37a05 	fsts	s15, [r3, #20]
  439134:	e2822018 	add	r2, r2, #24	; 0x18
  439138:	e2833018 	add	r3, r3, #24	; 0x18
  43913c:	e1510002 	cmp	r1, r2
  439140:	1affffed 	bne	4390fc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xc74>
  439144:	e2877018 	add	r7, r7, #24	; 0x18
  439148:	e59d0038 	ldr	r0, [sp, #56]
  43914c:	e0673001 	rsb	r3, r7, r1
  439150:	e59d1040 	ldr	r1, [sp, #64]
  439154:	e59d2044 	ldr	r2, [sp, #68]
  439158:	e1a031a3 	lsr	r3, r3, #3
  43915c:	e0030391 	mul	r3, r1, r3
  439160:	e3c3320e 	bic	r3, r3, #-536870912	; 0xe0000000
  439164:	e2833001 	add	r3, r3, #1	; 0x1
  439168:	e0833083 	add	r3, r3, r3, lsl #1
  43916c:	e0822183 	add	r2, r2, r3, lsl #3
  439170:	e58d2044 	str	r2, [sp, #68]
  439174:	e7963000 	ldr	r3, [r6, r0]
  439178:	e5930000 	ldr	r0, [r3]
  43917c:	e3500000 	cmp	r0, #0	; 0x0
  439180:	0a000003 	beq	439194 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xd0c>
  439184:	e3a01000 	mov	r1, #0	; 0x0
  439188:	e58dc02c 	str	ip, [sp, #44]
  43918c:	ebfd4c7b 	bl	38c380 <_Z10CustomFreePvi>
  439190:	e59dc02c 	ldr	ip, [sp, #44]
  439194:	e59d1038 	ldr	r1, [sp, #56]
  439198:	e08cc08c 	add	ip, ip, ip, lsl #1
  43919c:	e088218c 	add	r2, r8, ip, lsl #3
  4391a0:	e7963001 	ldr	r3, [r6, r1]
  4391a4:	e5832008 	str	r2, [r3, #8]
  4391a8:	e59d2044 	ldr	r2, [sp, #68]
  4391ac:	e5838000 	str	r8, [r3]
  4391b0:	e5832004 	str	r2, [r3, #4]
  4391b4:	eafffd6b 	b	438768 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2e0>
  4391b8:	e3a00018 	mov	r0, #24	; 0x18
  4391bc:	e58d3030 	str	r3, [sp, #48]
  4391c0:	e58dc02c 	str	ip, [sp, #44]
  4391c4:	e0000c90 	mul	r0, r0, ip
  4391c8:	ebfd4c66 	bl	38c368 <_Z11CustomAllocj>
  4391cc:	e59dc02c 	ldr	ip, [sp, #44]
  4391d0:	e59d3030 	ldr	r3, [sp, #48]
  4391d4:	e1a08000 	mov	r8, r0
  4391d8:	eaffff90 	b	439020 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xb98>
  4391dc:	e3a00018 	mov	r0, #24	; 0x18
  4391e0:	e58d3030 	str	r3, [sp, #48]
  4391e4:	e58dc02c 	str	ip, [sp, #44]
  4391e8:	e0000c90 	mul	r0, r0, ip
  4391ec:	ebfd4c5d 	bl	38c368 <_Z11CustomAllocj>
  4391f0:	e59dc02c 	ldr	ip, [sp, #44]
  4391f4:	e59d3030 	ldr	r3, [sp, #48]
  4391f8:	e1a08000 	mov	r8, r0
  4391fc:	eafffef7 	b	438de0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x958>
  439200:	e51f04d8 	ldr	r0, [pc, #-1240]	; 438d30 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x8a8>
  439204:	e08f0000 	add	r0, pc, r0
  439208:	eb2000c8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  43920c:	e51f04e0 	ldr	r0, [pc, #-1248]	; 438d34 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x8ac>
  439210:	e08f0000 	add	r0, pc, r0
  439214:	eb2000c5 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
