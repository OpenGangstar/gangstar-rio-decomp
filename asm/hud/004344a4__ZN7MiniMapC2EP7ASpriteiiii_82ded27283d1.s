/* _ZN7MiniMapC2EP7ASpriteiiii
 * MiniMap::MiniMap(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4783
 * Address: 0x004344a4  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 4783
 * Status: analysis listing
 */

004344a4 <_ZN7MiniMapC2EP7ASpriteiiii>:
  4344a4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4344a8:	e24dd010 	sub	sp, sp, #16	; 0x10
  4344ac:	e1a06003 	mov	r6, r3
  4344b0:	e59f815c 	ldr	r8, [pc, #348]	; 434614 <_ZN7MiniMapC2EP7ASpriteiiii+0x170>
  4344b4:	e3a0300f 	mov	r3, #15	; 0xf
  4344b8:	e1a04000 	mov	r4, r0
  4344bc:	e3a05000 	mov	r5, #0	; 0x0
  4344c0:	e1a07001 	mov	r7, r1
  4344c4:	e3a0c001 	mov	ip, #1	; 0x1
  4344c8:	e58d5004 	str	r5, [sp, #4]
  4344cc:	e58d5008 	str	r5, [sp, #8]
  4344d0:	e08f8008 	add	r8, pc, r8
  4344d4:	e58dc000 	str	ip, [sp]
  4344d8:	eb001f0c 	bl	43c110 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEbPFvPvEPFvPKvE>
  4344dc:	e59f1134 	ldr	r1, [pc, #308]	; 434618 <_ZN7MiniMapC2EP7ASpriteiiii+0x174>
  4344e0:	e284207c 	add	r2, r4, #124	; 0x7c
  4344e4:	eddf7a47 	flds	s15, [pc, #284]
  4344e8:	e5842080 	str	r2, [r4, #128]
  4344ec:	edc47a29 	fsts	s15, [r4, #164]
  4344f0:	eddf7a45 	flds	s15, [pc, #276]
  4344f4:	e798a001 	ldr	sl, [r8, r1]
  4344f8:	e3a01006 	mov	r1, #6	; 0x6
  4344fc:	e5841088 	str	r1, [r4, #136]
  434500:	e59d1034 	ldr	r1, [sp, #52]
  434504:	edc47a2a 	fsts	s15, [r4, #168]
  434508:	eef77a00 	fconsts	s15, #112
  43450c:	e59f3108 	ldr	r3, [pc, #264]	; 43461c <_ZN7MiniMapC2EP7ASpriteiiii+0x178>
  434510:	e58450b4 	str	r5, [r4, #180]
  434514:	e58410b0 	str	r1, [r4, #176]
  434518:	e7983003 	ldr	r3, [r8, r3]
  43451c:	e584207c 	str	r2, [r4, #124]
  434520:	e2831080 	add	r1, r3, #128	; 0x80
  434524:	e5845084 	str	r5, [r4, #132]
  434528:	e584100c 	str	r1, [r4, #12]
  43452c:	e2831008 	add	r1, r3, #8	; 0x8
  434530:	e5845090 	str	r5, [r4, #144]
  434534:	e2833060 	add	r3, r3, #96	; 0x60
  434538:	e884000a 	stm	r4, {r1, r3}
  43453c:	edc47a23 	fsts	s15, [r4, #140]
  434540:	eddf7a32 	flds	s15, [pc, #200]
  434544:	edc47a2b 	fsts	s15, [r4, #172]
  434548:	eef37a04 	fconsts	s15, #52
  43454c:	e5845094 	str	r5, [r4, #148]
  434550:	e5845098 	str	r5, [r4, #152]
  434554:	e584509c 	str	r5, [r4, #156]
  434558:	edc47a28 	fsts	s15, [r4, #160]
  43455c:	e59a3000 	ldr	r3, [sl]
  434560:	e3130001 	tst	r3, #1	; 0x1
  434564:	0a000016 	beq	4345c4 <_ZN7MiniMapC2EP7ASpriteiiii+0x120>
  434568:	e59f50b0 	ldr	r5, [pc, #176]	; 434620 <_ZN7MiniMapC2EP7ASpriteiiii+0x17c>
  43456c:	e7980005 	ldr	r0, [r8, r5]
  434570:	e1a01007 	mov	r1, r7
  434574:	e1a02006 	mov	r2, r6
  434578:	e59d3030 	ldr	r3, [sp, #48]
  43457c:	eb001d31 	bl	43ba48 <_ZN12TargetMarker4initEP7ASpriteii>
  434580:	edd47a22 	flds	s15, [r4, #136]
  434584:	eef87ae7 	fsitos	s15, s15
  434588:	ed946a16 	flds	s12, [r4, #88]
  43458c:	ed947a17 	flds	s14, [r4, #92]
  434590:	edd46a18 	flds	s13, [r4, #96]
  434594:	edd45a19 	flds	s11, [r4, #100]
  434598:	e1a00004 	mov	r0, r4
  43459c:	ee755ae7 	fsubs	s11, s11, s15
  4345a0:	ee376a86 	fadds	s12, s15, s12
  4345a4:	edc45a19 	fsts	s11, [r4, #100]
  4345a8:	ee377a87 	fadds	s14, s15, s14
  4345ac:	ed846a16 	fsts	s12, [r4, #88]
  4345b0:	ee767ae7 	fsubs	s15, s13, s15
  4345b4:	ed847a17 	fsts	s14, [r4, #92]
  4345b8:	edc47a18 	fsts	s15, [r4, #96]
  4345bc:	e28dd010 	add	sp, sp, #16	; 0x10
  4345c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4345c4:	e1a0000a 	mov	r0, sl
  4345c8:	ebfcf23a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4345cc:	e3500000 	cmp	r0, #0	; 0x0
  4345d0:	0affffe4 	beq	434568 <_ZN7MiniMapC2EP7ASpriteiiii+0xc4>
  4345d4:	e59f5044 	ldr	r5, [pc, #68]	; 434620 <_ZN7MiniMapC2EP7ASpriteiiii+0x17c>
  4345d8:	e7989005 	ldr	r9, [r8, r5]
  4345dc:	e1a00009 	mov	r0, r9
  4345e0:	eb001d0b 	bl	43ba14 <_ZN12TargetMarkerC1Ev>
  4345e4:	e1a0000a 	mov	r0, sl
  4345e8:	ebfcf2e0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4345ec:	e59f3030 	ldr	r3, [pc, #48]	; 434624 <_ZN7MiniMapC2EP7ASpriteiiii+0x180>
  4345f0:	e1a00009 	mov	r0, r9
  4345f4:	e7981003 	ldr	r1, [r8, r3]
  4345f8:	e59f3028 	ldr	r3, [pc, #40]	; 434628 <_ZN7MiniMapC2EP7ASpriteiiii+0x184>
  4345fc:	e7982003 	ldr	r2, [r8, r3]
  434600:	ebfcf106 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  434604:	eaffffd8 	b	43456c <_ZN7MiniMapC2EP7ASpriteiiii+0xc8>
  434608:	42c80000 	.word	0x42c80000
  43460c:	3f19999a 	.word	0x3f19999a
  434610:	3f99999a 	.word	0x3f99999a
  434614:	00a50fd4 	.word	0x00a50fd4
  434618:	00001f54 	.word	0x00001f54
  43461c:	0000107c 	.word	0x0000107c
  434620:	00000f74 	.word	0x00000f74
  434624:	000021a4 	.word	0x000021a4
  434628:	00001838 	.word	0x00001838
