/* _ZN7MiniMapC1EP7ASpriteiiii
 * MiniMap::MiniMap(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8567
 * Address: 0x0043462c  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 8567
 * Status: analysis listing
 */

0043462c <_ZN7MiniMapC1EP7ASpriteiiii>:
  43462c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  434630:	e24dd010 	sub	sp, sp, #16	; 0x10
  434634:	e1a06003 	mov	r6, r3
  434638:	e59f815c 	ldr	r8, [pc, #348]	; 43479c <_ZN7MiniMapC1EP7ASpriteiiii+0x170>
  43463c:	e3a0300f 	mov	r3, #15	; 0xf
  434640:	e1a04000 	mov	r4, r0
  434644:	e3a05000 	mov	r5, #0	; 0x0
  434648:	e1a07001 	mov	r7, r1
  43464c:	e3a0c001 	mov	ip, #1	; 0x1
  434650:	e58d5004 	str	r5, [sp, #4]
  434654:	e58d5008 	str	r5, [sp, #8]
  434658:	e08f8008 	add	r8, pc, r8
  43465c:	e58dc000 	str	ip, [sp]
  434660:	eb001eaa 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  434664:	e59f1134 	ldr	r1, [pc, #308]	; 4347a0 <_ZN7MiniMapC1EP7ASpriteiiii+0x174>
  434668:	e284207c 	add	r2, r4, #124	; 0x7c
  43466c:	eddf7a47 	flds	s15, [pc, #284]
  434670:	e5842080 	str	r2, [r4, #128]
  434674:	edc47a29 	fsts	s15, [r4, #164]
  434678:	eddf7a45 	flds	s15, [pc, #276]
  43467c:	e798a001 	ldr	sl, [r8, r1]
  434680:	e3a01006 	mov	r1, #6	; 0x6
  434684:	e5841088 	str	r1, [r4, #136]
  434688:	e59d1034 	ldr	r1, [sp, #52]
  43468c:	edc47a2a 	fsts	s15, [r4, #168]
  434690:	eef77a00 	fconsts	s15, #112
  434694:	e59f3108 	ldr	r3, [pc, #264]	; 4347a4 <_ZN7MiniMapC1EP7ASpriteiiii+0x178>
  434698:	e58450b4 	str	r5, [r4, #180]
  43469c:	e58410b0 	str	r1, [r4, #176]
  4346a0:	e7983003 	ldr	r3, [r8, r3]
  4346a4:	e584207c 	str	r2, [r4, #124]
  4346a8:	e2831080 	add	r1, r3, #128	; 0x80
  4346ac:	e5845084 	str	r5, [r4, #132]
  4346b0:	e584100c 	str	r1, [r4, #12]
  4346b4:	e2831008 	add	r1, r3, #8	; 0x8
  4346b8:	e5845090 	str	r5, [r4, #144]
  4346bc:	e2833060 	add	r3, r3, #96	; 0x60
  4346c0:	e884000a 	stm	r4, {r1, r3}
  4346c4:	edc47a23 	fsts	s15, [r4, #140]
  4346c8:	eddf7a32 	flds	s15, [pc, #200]
  4346cc:	edc47a2b 	fsts	s15, [r4, #172]
  4346d0:	eef37a04 	fconsts	s15, #52
  4346d4:	e5845094 	str	r5, [r4, #148]
  4346d8:	e5845098 	str	r5, [r4, #152]
  4346dc:	e584509c 	str	r5, [r4, #156]
  4346e0:	edc47a28 	fsts	s15, [r4, #160]
  4346e4:	e59a3000 	ldr	r3, [sl]
  4346e8:	e3130001 	tst	r3, #1	; 0x1
  4346ec:	0a000016 	beq	43474c <_ZN7MiniMapC1EP7ASpriteiiii+0x120>
  4346f0:	e59f50b0 	ldr	r5, [pc, #176]	; 4347a8 <_ZN7MiniMapC1EP7ASpriteiiii+0x17c>
  4346f4:	e7980005 	ldr	r0, [r8, r5]
  4346f8:	e1a01007 	mov	r1, r7
  4346fc:	e1a02006 	mov	r2, r6
  434700:	e59d3030 	ldr	r3, [sp, #48]
  434704:	eb001ccf 	bl	43ba48 <_ZN12TargetMarker4initEP7ASpriteii>
  434708:	edd47a22 	flds	s15, [r4, #136]
  43470c:	eef87ae7 	fsitos	s15, s15
  434710:	ed946a16 	flds	s12, [r4, #88]
  434714:	ed947a17 	flds	s14, [r4, #92]
  434718:	edd46a18 	flds	s13, [r4, #96]
  43471c:	edd45a19 	flds	s11, [r4, #100]
  434720:	e1a00004 	mov	r0, r4
  434724:	ee755ae7 	fsubs	s11, s11, s15
  434728:	ee376a86 	fadds	s12, s15, s12
  43472c:	edc45a19 	fsts	s11, [r4, #100]
  434730:	ee377a87 	fadds	s14, s15, s14
  434734:	ed846a16 	fsts	s12, [r4, #88]
  434738:	ee767ae7 	fsubs	s15, s13, s15
  43473c:	ed847a17 	fsts	s14, [r4, #92]
  434740:	edc47a18 	fsts	s15, [r4, #96]
  434744:	e28dd010 	add	sp, sp, #16	; 0x10
  434748:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  43474c:	e1a0000a 	mov	r0, sl
  434750:	ebfcf1d8 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  434754:	e3500000 	cmp	r0, #0	; 0x0
  434758:	0affffe4 	beq	4346f0 <_ZN7MiniMapC1EP7ASpriteiiii+0xc4>
  43475c:	e59f5044 	ldr	r5, [pc, #68]	; 4347a8 <_ZN7MiniMapC1EP7ASpriteiiii+0x17c>
  434760:	e7989005 	ldr	r9, [r8, r5]
  434764:	e1a00009 	mov	r0, r9
  434768:	eb001ca9 	bl	43ba14 <_ZN12TargetMarkerC1Ev>
  43476c:	e1a0000a 	mov	r0, sl
  434770:	ebfcf27e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  434774:	e59f3030 	ldr	r3, [pc, #48]	; 4347ac <_ZN7MiniMapC1EP7ASpriteiiii+0x180>
  434778:	e1a00009 	mov	r0, r9
  43477c:	e7981003 	ldr	r1, [r8, r3]
  434780:	e59f3028 	ldr	r3, [pc, #40]	; 4347b0 <_ZN7MiniMapC1EP7ASpriteiiii+0x184>
  434784:	e7982003 	ldr	r2, [r8, r3]
  434788:	ebfcf0a4 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43478c:	eaffffd8 	b	4346f4 <_ZN7MiniMapC1EP7ASpriteiiii+0xc8>
  434790:	42c80000 	.word	0x42c80000
  434794:	3f19999a 	.word	0x3f19999a
  434798:	3f99999a 	.word	0x3f99999a
  43479c:	00a50e4c 	.word	0x00a50e4c
  4347a0:	00001f54 	.word	0x00001f54
  4347a4:	0000107c 	.word	0x0000107c
  4347a8:	00000f74 	.word	0x00000f74
  4347ac:	000021a4 	.word	0x000021a4
  4347b0:	00001838 	.word	0x00001838
