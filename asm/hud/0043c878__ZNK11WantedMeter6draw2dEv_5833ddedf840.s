/* _ZNK11WantedMeter6draw2dEv
 * WantedMeter::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16737
 * Address: 0x0043c878  Size: 0x250
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16737
 * Status: analysis listing
 */

0043c878 <_ZNK11WantedMeter6draw2dEv>:
  43c878:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43c87c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  43c880:	e5903024 	ldr	r3, [r0, #36]
  43c884:	e24dd010 	sub	sp, sp, #16	; 0x10
  43c888:	e1a04000 	mov	r4, r0
  43c88c:	e3130001 	tst	r3, #1	; 0x1
  43c890:	0a00006f 	beq	43ca54 <_ZNK11WantedMeter6draw2dEv+0x1dc>
  43c894:	e59f2220 	ldr	r2, [pc, #544]	; 43cabc <_ZNK11WantedMeter6draw2dEv+0x244>
  43c898:	e3a03000 	mov	r3, #0	; 0x0
  43c89c:	e58d3008 	str	r3, [sp, #8]
  43c8a0:	e79f5002 	ldr	r5, [pc, r2]
  43c8a4:	e58d300c 	str	r3, [sp, #12]
  43c8a8:	e5950000 	ldr	r0, [r5]
  43c8ac:	ebfd8c37 	bl	39f990 <_ZNK11Application16IsSecondScreenOnEv>
  43c8b0:	e3500000 	cmp	r0, #0	; 0x0
  43c8b4:	0eb78a00 	fconstseq	s16, #112
  43c8b8:	0ef08a48 	fcpyseq	s17, s16
  43c8bc:	1a000067 	bne	43ca60 <_ZNK11WantedMeter6draw2dEv+0x1e8>
  43c8c0:	e59f31f8 	ldr	r3, [pc, #504]	; 43cac0 <_ZNK11WantedMeter6draw2dEv+0x248>
  43c8c4:	e79f5003 	ldr	r5, [pc, r3]
  43c8c8:	e5956000 	ldr	r6, [r5]
  43c8cc:	e3560000 	cmp	r6, #0	; 0x0
  43c8d0:	0a00006f 	beq	43ca94 <_ZNK11WantedMeter6draw2dEv+0x21c>
  43c8d4:	e5941068 	ldr	r1, [r4, #104]
  43c8d8:	eef79a00 	fconsts	s19, #112
  43c8dc:	e594002c 	ldr	r0, [r4, #44]
  43c8e0:	e3a05000 	mov	r5, #0	; 0x0
  43c8e4:	e5968004 	ldr	r8, [r6, #4]
  43c8e8:	eb06ba43 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43c8ec:	e3e07000 	mvn	r7, #0	; 0x0
  43c8f0:	ee38aae9 	fsubs	s20, s17, s19
  43c8f4:	ee789a69 	fsubs	s19, s16, s19
  43c8f8:	e1a03000 	mov	r3, r0
  43c8fc:	e594002c 	ldr	r0, [r4, #44]
  43c900:	e5d31015 	ldrb	r1, [r3, #21]
  43c904:	e5d33014 	ldrb	r3, [r3, #20]
  43c908:	e1831401 	orr	r1, r3, r1, lsl #8
  43c90c:	e6bf1071 	sxth	r1, r1
  43c910:	eb06ba40 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43c914:	e5942070 	ldr	r2, [r4, #112]
  43c918:	e594302c 	ldr	r3, [r4, #44]
  43c91c:	e0020892 	mul	r2, r2, r8
  43c920:	ee092a10 	fmsr	s18, r2
  43c924:	eeb89ac9 	fsitos	s18, s18
  43c928:	e5837034 	str	r7, [r3, #52]
  43c92c:	e5835028 	str	r5, [r3, #40]
  43c930:	e583502c 	str	r5, [r3, #44]
  43c934:	eefd7ac9 	ftosizs	s15, s18
  43c938:	edc37a0c 	fsts	s15, [r3, #48]
  43c93c:	ed9d6a03 	flds	s12, [sp, #12]
  43c940:	eddd6a02 	flds	s13, [sp, #8]
  43c944:	eeb86ac6 	fsitos	s12, s12
  43c948:	eef86ae6 	fsitos	s13, s13
  43c94c:	e1a06000 	mov	r6, r0
  43c950:	e5d00003 	ldrb	r0, [r0, #3]
  43c954:	e5d61005 	ldrb	r1, [r6, #5]
  43c958:	e5d62002 	ldrb	r2, [r6, #2]
  43c95c:	e5d63004 	ldrb	r3, [r6, #4]
  43c960:	e1822400 	orr	r2, r2, r0, lsl #8
  43c964:	e594002c 	ldr	r0, [r4, #44]
  43c968:	e1833401 	orr	r3, r3, r1, lsl #8
  43c96c:	e5941030 	ldr	r1, [r4, #48]
  43c970:	e6bf2072 	sxth	r2, r2
  43c974:	ee072a10 	fmsr	s14, r2
  43c978:	e6bf3073 	sxth	r3, r3
  43c97c:	eeb87ac7 	fsitos	s14, s14
  43c980:	ee073a90 	fmsr	s15, r3
  43c984:	e58d5000 	str	r5, [sp]
  43c988:	eef87ae7 	fsitos	s15, s15
  43c98c:	ee277a29 	fmuls	s14, s14, s19
  43c990:	ee677a8a 	fmuls	s15, s15, s20
  43c994:	ee067a08 	fmacs	s14, s12, s16
  43c998:	ee487aa6 	fmacs	s15, s17, s13
  43c99c:	eebd7ac7 	ftosizs	s14, s14
  43c9a0:	eefd7ae7 	ftosizs	s15, s15
  43c9a4:	ee172a10 	fmrs	r2, s14
  43c9a8:	ee173a90 	fmrs	r3, s15
  43c9ac:	eb06bc14 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43c9b0:	edd47a1d 	flds	s15, [r4, #116]
  43c9b4:	ee697a27 	fmuls	s15, s18, s15
  43c9b8:	e594302c 	ldr	r3, [r4, #44]
  43c9bc:	e5837034 	str	r7, [r3, #52]
  43c9c0:	e5835028 	str	r5, [r3, #40]
  43c9c4:	e583502c 	str	r5, [r3, #44]
  43c9c8:	eefd7ae7 	ftosizs	s15, s15
  43c9cc:	edc37a0c 	fsts	s15, [r3, #48]
  43c9d0:	e5d61005 	ldrb	r1, [r6, #5]
  43c9d4:	e5d60003 	ldrb	r0, [r6, #3]
  43c9d8:	ed9d6a03 	flds	s12, [sp, #12]
  43c9dc:	e5d62002 	ldrb	r2, [r6, #2]
  43c9e0:	eeb86ac6 	fsitos	s12, s12
  43c9e4:	e5d63004 	ldrb	r3, [r6, #4]
  43c9e8:	eddd6a02 	flds	s13, [sp, #8]
  43c9ec:	e1822400 	orr	r2, r2, r0, lsl #8
  43c9f0:	e594002c 	ldr	r0, [r4, #44]
  43c9f4:	e1833401 	orr	r3, r3, r1, lsl #8
  43c9f8:	e5941068 	ldr	r1, [r4, #104]
  43c9fc:	e6bf2072 	sxth	r2, r2
  43ca00:	ee072a10 	fmsr	s14, r2
  43ca04:	e6bf3073 	sxth	r3, r3
  43ca08:	ee073a90 	fmsr	s15, r3
  43ca0c:	e58d5000 	str	r5, [sp]
  43ca10:	eeb87ac7 	fsitos	s14, s14
  43ca14:	eef87ae7 	fsitos	s15, s15
  43ca18:	ee297a87 	fmuls	s14, s19, s14
  43ca1c:	ee6a7a27 	fmuls	s15, s20, s15
  43ca20:	eef86ae6 	fsitos	s13, s13
  43ca24:	ee067a08 	fmacs	s14, s12, s16
  43ca28:	ee487aa6 	fmacs	s15, s17, s13
  43ca2c:	eebd7ac7 	ftosizs	s14, s14
  43ca30:	eefd7ae7 	ftosizs	s15, s15
  43ca34:	ee172a10 	fmrs	r2, s14
  43ca38:	ee173a90 	fmrs	r3, s15
  43ca3c:	eb06bbf0 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43ca40:	e594302c 	ldr	r3, [r4, #44]
  43ca44:	e5837034 	str	r7, [r3, #52]
  43ca48:	e583502c 	str	r5, [r3, #44]
  43ca4c:	e5835028 	str	r5, [r3, #40]
  43ca50:	e5837030 	str	r7, [r3, #48]
  43ca54:	e28dd010 	add	sp, sp, #16	; 0x10
  43ca58:	ecbd8b06 	vldmia	sp!, {d8-d10}
  43ca5c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43ca60:	ebfd3824 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  43ca64:	e1a03000 	mov	r3, r0
  43ca68:	e5950000 	ldr	r0, [r5]
  43ca6c:	edd38a0b 	flds	s17, [r3, #44]
  43ca70:	ed938a0a 	flds	s16, [r3, #40]
  43ca74:	ebfd8bcb 	bl	39f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>
  43ca78:	e3500000 	cmp	r0, #0	; 0x0
  43ca7c:	0affff8f 	beq	43c8c0 <_ZNK11WantedMeter6draw2dEv+0x48>
  43ca80:	e5950000 	ldr	r0, [r5]
  43ca84:	e28d100c 	add	r1, sp, #12	; 0xc
  43ca88:	e28d2008 	add	r2, sp, #8	; 0x8
  43ca8c:	ebfd8bb6 	bl	39f96c <_ZNK11Application23GetSecondScreenSafeAreaERiS0_>
  43ca90:	eaffff8a 	b	43c8c0 <_ZNK11WantedMeter6draw2dEv+0x48>
  43ca94:	e59f1028 	ldr	r1, [pc, #40]	; 43cac4 <_ZNK11WantedMeter6draw2dEv+0x24c>
  43ca98:	e3a02085 	mov	r2, #133	; 0x85
  43ca9c:	e3a03001 	mov	r3, #1	; 0x1
  43caa0:	e3a00080 	mov	r0, #128	; 0x80
  43caa4:	e08f1001 	add	r1, pc, r1
  43caa8:	ebfd3dff 	bl	38c2ac <_Z11CustomAllocjPKcii>
  43caac:	e1a06000 	mov	r6, r0
  43cab0:	eb0050f6 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  43cab4:	e5856000 	str	r6, [r5]
  43cab8:	eaffff85 	b	43c8d4 <_ZNK11WantedMeter6draw2dEv+0x5c>
  43cabc:	00a4d3e4 	.word	0x00a4d3e4
  43cac0:	00a4b834 	.word	0x00a4b834
  43cac4:	008ed4c0 	.word	0x008ed4c0
