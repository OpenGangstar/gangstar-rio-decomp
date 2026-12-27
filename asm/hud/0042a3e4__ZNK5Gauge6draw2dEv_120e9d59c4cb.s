/* _ZNK5Gauge6draw2dEv
 * Gauge::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35062
 * Address: 0x0042a3e4  Size: 0x318
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35062
 * Status: analysis listing
 */

0042a3e4 <_ZNK5Gauge6draw2dEv>:
  42a3e4:	e92d4070 	push	{r4, r5, r6, lr}
  42a3e8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  42a3ec:	e24dd010 	sub	sp, sp, #16	; 0x10
  42a3f0:	e1a04000 	mov	r4, r0
  42a3f4:	eb0020b5 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  42a3f8:	e59f22f8 	ldr	r2, [pc, #760]	; 42a6f8 <_ZNK5Gauge6draw2dEv+0x314>
  42a3fc:	e3a03000 	mov	r3, #0	; 0x0
  42a400:	e58d3008 	str	r3, [sp, #8]
  42a404:	e79f5002 	ldr	r5, [pc, r2]
  42a408:	e58d300c 	str	r3, [sp, #12]
  42a40c:	e5950000 	ldr	r0, [r5]
  42a410:	ebfdd55e 	bl	39f990 <_ZNK11Application16IsSecondScreenOnEv>
  42a414:	e3500000 	cmp	r0, #0	; 0x0
  42a418:	0eb78a00 	fconstseq	s16, #112
  42a41c:	0ef08a48 	fcpyseq	s17, s16
  42a420:	1a00009b 	bne	42a694 <_ZNK5Gauge6draw2dEv+0x2b0>
  42a424:	e5941030 	ldr	r1, [r4, #48]
  42a428:	eef79a00 	fconsts	s19, #112
  42a42c:	e594002c 	ldr	r0, [r4, #44]
  42a430:	e3a06000 	mov	r6, #0	; 0x0
  42a434:	eb070370 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  42a438:	ee389ae9 	fsubs	s18, s17, s19
  42a43c:	ee789a69 	fsubs	s19, s16, s19
  42a440:	e1a03000 	mov	r3, r0
  42a444:	e594002c 	ldr	r0, [r4, #44]
  42a448:	e5d31015 	ldrb	r1, [r3, #21]
  42a44c:	e5d33014 	ldrb	r3, [r3, #20]
  42a450:	e1831401 	orr	r1, r3, r1, lsl #8
  42a454:	e6bf1071 	sxth	r1, r1
  42a458:	eb07036e 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  42a45c:	e594302c 	ldr	r3, [r4, #44]
  42a460:	e5942078 	ldr	r2, [r4, #120]
  42a464:	e5941070 	ldr	r1, [r4, #112]
  42a468:	e594c074 	ldr	ip, [r4, #116]
  42a46c:	e1a05000 	mov	r5, r0
  42a470:	e594007c 	ldr	r0, [r4, #124]
  42a474:	e583c02c 	str	ip, [r3, #44]
  42a478:	e5831028 	str	r1, [r3, #40]
  42a47c:	e5830034 	str	r0, [r3, #52]
  42a480:	e5832030 	str	r2, [r3, #48]
  42a484:	edd46a24 	flds	s13, [r4, #144]
  42a488:	eddd7a03 	flds	s15, [sp, #12]
  42a48c:	eef86ae6 	fsitos	s13, s13
  42a490:	e5d51005 	ldrb	r1, [r5, #5]
  42a494:	e5d53004 	ldrb	r3, [r5, #4]
  42a498:	e5d52003 	ldrb	r2, [r5, #3]
  42a49c:	e1831401 	orr	r1, r3, r1, lsl #8
  42a4a0:	e5d53002 	ldrb	r3, [r5, #2]
  42a4a4:	e594002c 	ldr	r0, [r4, #44]
  42a4a8:	e6bf1071 	sxth	r1, r1
  42a4ac:	ee071a10 	fmsr	s14, r1
  42a4b0:	eef87ae7 	fsitos	s15, s15
  42a4b4:	e1833402 	orr	r3, r3, r2, lsl #8
  42a4b8:	e5941030 	ldr	r1, [r4, #48]
  42a4bc:	e6bf3073 	sxth	r3, r3
  42a4c0:	ee063a10 	fmsr	s12, r3
  42a4c4:	e58d6000 	str	r6, [sp]
  42a4c8:	ee567a88 	fmscs	s15, s13, s16
  42a4cc:	eddd6a02 	flds	s13, [sp, #8]
  42a4d0:	eeb87ac7 	fsitos	s14, s14
  42a4d4:	ee277a09 	fmuls	s14, s14, s18
  42a4d8:	eeb86ac6 	fsitos	s12, s12
  42a4dc:	eef86ae6 	fsitos	s13, s13
  42a4e0:	ee467a29 	fmacs	s15, s12, s19
  42a4e4:	ee067aa8 	fmacs	s14, s13, s17
  42a4e8:	eefd7ae7 	ftosizs	s15, s15
  42a4ec:	eebd7ac7 	ftosizs	s14, s14
  42a4f0:	ee172a90 	fmrs	r2, s15
  42a4f4:	ee173a10 	fmrs	r3, s14
  42a4f8:	eb070541 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  42a4fc:	e594302c 	ldr	r3, [r4, #44]
  42a500:	e3e02000 	mvn	r2, #0	; 0x0
  42a504:	e583602c 	str	r6, [r3, #44]
  42a508:	e5832034 	str	r2, [r3, #52]
  42a50c:	e5836028 	str	r6, [r3, #40]
  42a510:	e5832030 	str	r2, [r3, #48]
  42a514:	e5d430a0 	ldrb	r3, [r4, #160]
  42a518:	e1530006 	cmp	r3, r6
  42a51c:	1a000036 	bne	42a5fc <_ZNK5Gauge6draw2dEv+0x218>
  42a520:	e5943088 	ldr	r3, [r4, #136]
  42a524:	e1530002 	cmp	r3, r2
  42a528:	0a000066 	beq	42a6c8 <_ZNK5Gauge6draw2dEv+0x2e4>
  42a52c:	edd47a20 	flds	s15, [r4, #128]
  42a530:	ee063a90 	fmsr	s13, r3
  42a534:	eef87ae7 	fsitos	s15, s15
  42a538:	e594302c 	ldr	r3, [r4, #44]
  42a53c:	e5941084 	ldr	r1, [r4, #132]
  42a540:	e594208c 	ldr	r2, [r4, #140]
  42a544:	e583102c 	str	r1, [r3, #44]
  42a548:	e5832034 	str	r2, [r3, #52]
  42a54c:	eeb87ae6 	fsitos	s14, s13
  42a550:	ee677a88 	fmuls	s15, s15, s16
  42a554:	ee277a08 	fmuls	s14, s14, s16
  42a558:	eefd7ae7 	ftosizs	s15, s15
  42a55c:	eebd7ac7 	ftosizs	s14, s14
  42a560:	edc37a0a 	fsts	s15, [r3, #40]
  42a564:	ed837a0c 	fsts	s14, [r3, #48]
  42a568:	edd46a24 	flds	s13, [r4, #144]
  42a56c:	eddd7a03 	flds	s15, [sp, #12]
  42a570:	eef86ae6 	fsitos	s13, s13
  42a574:	e5d51005 	ldrb	r1, [r5, #5]
  42a578:	e5d53004 	ldrb	r3, [r5, #4]
  42a57c:	e3a06000 	mov	r6, #0	; 0x0
  42a580:	e5d52003 	ldrb	r2, [r5, #3]
  42a584:	e1831401 	orr	r1, r3, r1, lsl #8
  42a588:	e5d53002 	ldrb	r3, [r5, #2]
  42a58c:	e594002c 	ldr	r0, [r4, #44]
  42a590:	e6bf1071 	sxth	r1, r1
  42a594:	ee071a10 	fmsr	s14, r1
  42a598:	e1833402 	orr	r3, r3, r2, lsl #8
  42a59c:	e59410b0 	ldr	r1, [r4, #176]
  42a5a0:	eef87ae7 	fsitos	s15, s15
  42a5a4:	e58d6000 	str	r6, [sp]
  42a5a8:	e6bf3073 	sxth	r3, r3
  42a5ac:	ee063a10 	fmsr	s12, r3
  42a5b0:	ee567a88 	fmscs	s15, s13, s16
  42a5b4:	eddd6a02 	flds	s13, [sp, #8]
  42a5b8:	eeb87ac7 	fsitos	s14, s14
  42a5bc:	ee297a07 	fmuls	s14, s18, s14
  42a5c0:	eeb86ac6 	fsitos	s12, s12
  42a5c4:	eef86ae6 	fsitos	s13, s13
  42a5c8:	ee497a86 	fmacs	s15, s19, s12
  42a5cc:	ee087aa6 	fmacs	s14, s17, s13
  42a5d0:	eefd7ae7 	ftosizs	s15, s15
  42a5d4:	eebd7ac7 	ftosizs	s14, s14
  42a5d8:	ee172a90 	fmrs	r2, s15
  42a5dc:	ee173a10 	fmrs	r3, s14
  42a5e0:	eb070507 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  42a5e4:	e594302c 	ldr	r3, [r4, #44]
  42a5e8:	e3e02000 	mvn	r2, #0	; 0x0
  42a5ec:	e583602c 	str	r6, [r3, #44]
  42a5f0:	e5832034 	str	r2, [r3, #52]
  42a5f4:	e5836028 	str	r6, [r3, #40]
  42a5f8:	e5832030 	str	r2, [r3, #48]
  42a5fc:	e59410b4 	ldr	r1, [r4, #180]
  42a600:	e3510000 	cmp	r1, #0	; 0x0
  42a604:	ba00001d 	blt	42a680 <_ZNK5Gauge6draw2dEv+0x29c>
  42a608:	edd46a24 	flds	s13, [r4, #144]
  42a60c:	eddd7a03 	flds	s15, [sp, #12]
  42a610:	eef86ae6 	fsitos	s13, s13
  42a614:	e5d50005 	ldrb	r0, [r5, #5]
  42a618:	e5d53004 	ldrb	r3, [r5, #4]
  42a61c:	e5d52003 	ldrb	r2, [r5, #3]
  42a620:	e1830400 	orr	r0, r3, r0, lsl #8
  42a624:	e5d53002 	ldrb	r3, [r5, #2]
  42a628:	e6bf0070 	sxth	r0, r0
  42a62c:	ee070a10 	fmsr	s14, r0
  42a630:	e1833402 	orr	r3, r3, r2, lsl #8
  42a634:	e594002c 	ldr	r0, [r4, #44]
  42a638:	eef87ae7 	fsitos	s15, s15
  42a63c:	e6bf3073 	sxth	r3, r3
  42a640:	ee063a10 	fmsr	s12, r3
  42a644:	e3a03000 	mov	r3, #0	; 0x0
  42a648:	e58d3000 	str	r3, [sp]
  42a64c:	ee567a88 	fmscs	s15, s13, s16
  42a650:	eddd6a02 	flds	s13, [sp, #8]
  42a654:	eeb87ac7 	fsitos	s14, s14
  42a658:	ee297a07 	fmuls	s14, s18, s14
  42a65c:	eeb86ac6 	fsitos	s12, s12
  42a660:	eef86ae6 	fsitos	s13, s13
  42a664:	ee497a86 	fmacs	s15, s19, s12
  42a668:	ee087aa6 	fmacs	s14, s17, s13
  42a66c:	eefd7ae7 	ftosizs	s15, s15
  42a670:	eebd7ac7 	ftosizs	s14, s14
  42a674:	ee172a90 	fmrs	r2, s15
  42a678:	ee173a10 	fmrs	r3, s14
  42a67c:	eb0704e0 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  42a680:	e1a00004 	mov	r0, r4
  42a684:	eb0020b6 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  42a688:	e28dd010 	add	sp, sp, #16	; 0x10
  42a68c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  42a690:	e8bd8070 	pop	{r4, r5, r6, pc}
  42a694:	ebfd8117 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  42a698:	e1a03000 	mov	r3, r0
  42a69c:	e5950000 	ldr	r0, [r5]
  42a6a0:	edd38a0b 	flds	s17, [r3, #44]
  42a6a4:	ed938a0a 	flds	s16, [r3, #40]
  42a6a8:	ebfdd4be 	bl	39f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>
  42a6ac:	e3500000 	cmp	r0, #0	; 0x0
  42a6b0:	0affff5b 	beq	42a424 <_ZNK5Gauge6draw2dEv+0x40>
  42a6b4:	e5950000 	ldr	r0, [r5]
  42a6b8:	e28d100c 	add	r1, sp, #12	; 0xc
  42a6bc:	e28d2008 	add	r2, sp, #8	; 0x8
  42a6c0:	ebfdd4a9 	bl	39f96c <_ZNK11Application23GetSecondScreenSafeAreaERiS0_>
  42a6c4:	eaffff56 	b	42a424 <_ZNK5Gauge6draw2dEv+0x40>
  42a6c8:	edd47a20 	flds	s15, [r4, #128]
  42a6cc:	eef87ae7 	fsitos	s15, s15
  42a6d0:	e594202c 	ldr	r2, [r4, #44]
  42a6d4:	e5940084 	ldr	r0, [r4, #132]
  42a6d8:	e594108c 	ldr	r1, [r4, #140]
  42a6dc:	e5823030 	str	r3, [r2, #48]
  42a6e0:	e582002c 	str	r0, [r2, #44]
  42a6e4:	e5821034 	str	r1, [r2, #52]
  42a6e8:	ee677a88 	fmuls	s15, s15, s16
  42a6ec:	eefd7ae7 	ftosizs	s15, s15
  42a6f0:	edc27a0a 	fsts	s15, [r2, #40]
  42a6f4:	eaffff9b 	b	42a568 <_ZNK5Gauge6draw2dEv+0x184>
  42a6f8:	00a5f880 	.word	0x00a5f880
