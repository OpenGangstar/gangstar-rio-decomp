/* _ZN5Trail10BuildPointEib
 * Trail::BuildPoint(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7555
 * Address: 0x00465834  Size: 0x2c4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 7555
 * Status: analysis listing
 */

00465834 <_ZN5Trail10BuildPointEib>:
  465834:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  465838:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  46583c:	e2515000 	subs	r5, r1, #0	; 0x0
  465840:	e24dd00c 	sub	sp, sp, #12	; 0xc
  465844:	e1a04000 	mov	r4, r0
  465848:	e1a07002 	mov	r7, r2
  46584c:	1a000089 	bne	465a78 <_ZN5Trail10BuildPointEib+0x244>
  465850:	e5903024 	ldr	r3, [r0, #36]
  465854:	edd37a00 	flds	s15, [r3]
  465858:	ed93aa07 	flds	s20, [r3, #28]
  46585c:	ed937a01 	flds	s14, [r3, #4]
  465860:	e283201c 	add	r2, r3, #28	; 0x1c
  465864:	ee3aaa67 	fsubs	s20, s20, s15
  465868:	ed928a02 	flds	s16, [r2, #8]
  46586c:	edd29a01 	flds	s19, [r2, #4]
  465870:	edd37a02 	flds	s15, [r3, #8]
  465874:	e1a06005 	mov	r6, r5
  465878:	ee799ac7 	fsubs	s19, s19, s14
  46587c:	ee388a67 	fsubs	s16, s16, s15
  465880:	ee697aa9 	fmuls	s15, s19, s19
  465884:	ee4a7a0a 	fmacs	s15, s20, s20
  465888:	ee487a08 	fmacs	s15, s16, s16
  46588c:	eef57a40 	fcmpzs	s15
  465890:	eef1fa10 	fmstat
  465894:	0a000006 	beq	4658b4 <_ZN5Trail10BuildPointEib+0x80>
  465898:	ee170a90 	fmrs	r0, s15
  46589c:	ebfc8e30 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  4658a0:	e5943024 	ldr	r3, [r4, #36]
  4658a4:	ee070a90 	fmsr	s15, r0
  4658a8:	ee288a27 	fmuls	s16, s16, s15
  4658ac:	ee2aaa27 	fmuls	s20, s20, s15
  4658b0:	ee699aa7 	fmuls	s19, s19, s15
  4658b4:	e0832006 	add	r2, r3, r6
  4658b8:	edd26a05 	flds	s13, [r2, #20]
  4658bc:	ee269a8a 	fmuls	s18, s13, s20
  4658c0:	edd27a03 	flds	s15, [r2, #12]
  4658c4:	ed927a04 	flds	s14, [r2, #16]
  4658c8:	ee179a88 	fmscs	s18, s15, s16
  4658cc:	ee678a08 	fmuls	s17, s14, s16
  4658d0:	ee568aa9 	fmscs	s17, s13, s19
  4658d4:	ee278aa9 	fmuls	s16, s15, s19
  4658d8:	ee697a09 	fmuls	s15, s18, s18
  4658dc:	ee178a0a 	fmscs	s16, s14, s20
  4658e0:	ee487aa8 	fmacs	s15, s17, s17
  4658e4:	ee487a08 	fmacs	s15, s16, s16
  4658e8:	eef57a40 	fcmpzs	s15
  4658ec:	eef1fa10 	fmstat
  4658f0:	0a000007 	beq	465914 <_ZN5Trail10BuildPointEib+0xe0>
  4658f4:	ee170a90 	fmrs	r0, s15
  4658f8:	ebfc8e19 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  4658fc:	e5943024 	ldr	r3, [r4, #36]
  465900:	e0832006 	add	r2, r3, r6
  465904:	ee070a90 	fmsr	s15, r0
  465908:	ee288a27 	fmuls	s16, s16, s15
  46590c:	ee688aa7 	fmuls	s17, s17, s15
  465910:	ee299a27 	fmuls	s18, s18, s15
  465914:	eef67a00 	fconsts	s15, #96
  465918:	edd45a02 	flds	s11, [r4, #8]
  46591c:	e594102c 	ldr	r1, [r4, #44]
  465920:	ed927a02 	flds	s14, [r2, #8]
  465924:	ed926a01 	flds	s12, [r2, #4]
  465928:	e0866003 	add	r6, r6, r3
  46592c:	e1510005 	cmp	r1, r5
  465930:	edd66a00 	flds	s13, [r6]
  465934:	ee657aa7 	fmuls	s15, s11, s15
  465938:	ee675a88 	fmuls	s11, s15, s16
  46593c:	ee278aa8 	fmuls	s16, s15, s17
  465940:	ee678a89 	fmuls	s17, s15, s18
  465944:	ee789a26 	fadds	s19, s16, s13
  465948:	ee38aa86 	fadds	s20, s17, s12
  46594c:	ee75aa87 	fadds	s21, s11, s14
  465950:	ee368ac8 	fsubs	s16, s13, s16
  465954:	ee768a68 	fsubs	s17, s12, s17
  465958:	ee379a65 	fsubs	s18, s14, s11
  46595c:	0a000057 	beq	465ac0 <_ZN5Trail10BuildPointEib+0x28c>
  465960:	e2852001 	add	r2, r5, #1	; 0x1
  465964:	e1a01282 	lsl	r1, r2, #5
  465968:	e0411102 	sub	r1, r1, r2, lsl #2
  46596c:	e0832001 	add	r2, r3, r1
  465970:	edd27a01 	flds	s15, [r2, #4]
  465974:	ee366a67 	fsubs	s12, s12, s15
  465978:	ed925a00 	flds	s10, [r2]
  46597c:	edd25a02 	flds	s11, [r2, #8]
  465980:	ee667a06 	fmuls	s15, s12, s12
  465984:	ee766ac5 	fsubs	s13, s13, s10
  465988:	ee467aa6 	fmacs	s15, s13, s13
  46598c:	ee377a65 	fsubs	s14, s14, s11
  465990:	ee477a07 	fmacs	s15, s14, s14
  465994:	ed9f7a54 	flds	s14, [pc, #336]
  465998:	eef17ae7 	fsqrts	s15, s15
  46599c:	ee87ba87 	fdivs	s22, s15, s14
  4659a0:	eddf7a52 	flds	s15, [pc, #328]
  4659a4:	ee3bba27 	fadds	s22, s22, s15
  4659a8:	e284104c 	add	r1, r4, #76	; 0x4c
  4659ac:	e3a02005 	mov	r2, #5	; 0x5
  4659b0:	e1a0000d 	mov	r0, sp
  4659b4:	e1a0600d 	mov	r6, sp
  4659b8:	ebffbbc7 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  4659bc:	e59d1004 	ldr	r1, [sp, #4]
  4659c0:	e3550000 	cmp	r5, #0	; 0x0
  4659c4:	e0855185 	add	r5, r5, r5, lsl #3
  4659c8:	0d917a19 	fldseq	s14, [r1, #100]
  4659cc:	0dd17a22 	fldseq	s15, [r1, #136]
  4659d0:	e1a00185 	lsl	r0, r5, #3
  4659d4:	ee183a10 	fmrs	r3, s16
  4659d8:	e0812000 	add	r2, r1, r0
  4659dc:	e7813185 	str	r3, [r1, r5, lsl #3]
  4659e0:	edc28a01 	fsts	s17, [r2, #4]
  4659e4:	ed829a02 	fsts	s18, [r2, #8]
  4659e8:	e594c040 	ldr	ip, [r4, #64]
  4659ec:	e2800024 	add	r0, r0, #36	; 0x24
  4659f0:	e0813000 	add	r3, r1, r0
  4659f4:	1d9fba3d 	fldsne	s22, [pc, #244]
  4659f8:	1eb07a4b 	fcpysne	s14, s22
  4659fc:	e582c018 	str	ip, [r2, #24]
  465a00:	ee19ca90 	fmrs	ip, s19
  465a04:	e781c000 	str	ip, [r1, r0]
  465a08:	ed83aa01 	fsts	s20, [r3, #4]
  465a0c:	edc3aa02 	fsts	s21, [r3, #8]
  465a10:	e5941040 	ldr	r1, [r4, #64]
  465a14:	e5831018 	str	r1, [r3, #24]
  465a18:	0e3b7a07 	faddseq	s14, s22, s14
  465a1c:	0e3bba27 	faddseq	s22, s22, s15
  465a20:	e3570000 	cmp	r7, #0	; 0x0
  465a24:	1a000027 	bne	465ac8 <_ZN5Trail10BuildPointEib+0x294>
  465a28:	eef77a00 	fconsts	s15, #112
  465a2c:	e594000c 	ldr	r0, [r4, #12]
  465a30:	e59f10bc 	ldr	r1, [pc, #188]	; 465af4 <_ZN5Trail10BuildPointEib+0x2c0>
  465a34:	ed827a07 	fsts	s14, [r2, #28]
  465a38:	e08f1001 	add	r1, pc, r1
  465a3c:	e0810180 	add	r0, r1, r0, lsl #3
  465a40:	ed907a01 	flds	s14, [r0, #4]
  465a44:	ee377ac7 	fsubs	s14, s15, s14
  465a48:	ed827a08 	fsts	s14, [r2, #32]
  465a4c:	e594200c 	ldr	r2, [r4, #12]
  465a50:	ed83ba07 	fsts	s22, [r3, #28]
  465a54:	e0812182 	add	r2, r1, r2, lsl #3
  465a58:	ed927a00 	flds	s14, [r2]
  465a5c:	ee777ac7 	fsubs	s15, s15, s14
  465a60:	edc37a08 	fsts	s15, [r3, #32]
  465a64:	e1a0000d 	mov	r0, sp
  465a68:	ebffbccd 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  465a6c:	e28dd00c 	add	sp, sp, #12	; 0xc
  465a70:	ecbd8b08 	vldmia	sp!, {d8-d11}
  465a74:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  465a78:	e2452001 	sub	r2, r5, #1	; 0x1
  465a7c:	e5903024 	ldr	r3, [r0, #36]
  465a80:	e1a06285 	lsl	r6, r5, #5
  465a84:	e1a00282 	lsl	r0, r2, #5
  465a88:	e0466105 	sub	r6, r6, r5, lsl #2
  465a8c:	e0400102 	sub	r0, r0, r2, lsl #2
  465a90:	e0831006 	add	r1, r3, r6
  465a94:	e0832000 	add	r2, r3, r0
  465a98:	ed918a02 	flds	s16, [r1, #8]
  465a9c:	edd27a02 	flds	s15, [r2, #8]
  465aa0:	ed91aa00 	flds	s20, [r1]
  465aa4:	ed927a00 	flds	s14, [r2]
  465aa8:	ee388a67 	fsubs	s16, s16, s15
  465aac:	edd19a01 	flds	s19, [r1, #4]
  465ab0:	edd27a01 	flds	s15, [r2, #4]
  465ab4:	ee3aaa47 	fsubs	s20, s20, s14
  465ab8:	ee799ae7 	fsubs	s19, s19, s15
  465abc:	eaffff6f 	b	465880 <_ZN5Trail10BuildPointEib+0x4c>
  465ac0:	ed9fba0a 	flds	s22, [pc, #40]
  465ac4:	eaffffb7 	b	4659a8 <_ZN5Trail10BuildPointEib+0x174>
  465ac8:	eddf7a08 	flds	s15, [pc, #32]
  465acc:	e3a01000 	mov	r1, #0	; 0x0
  465ad0:	edc27a07 	fsts	s15, [r2, #28]
  465ad4:	edc27a08 	fsts	s15, [r2, #32]
  465ad8:	edc37a08 	fsts	s15, [r3, #32]
  465adc:	edc37a07 	fsts	s15, [r3, #28]
  465ae0:	e5c3101b 	strb	r1, [r3, #27]
  465ae4:	e5c2101b 	strb	r1, [r2, #27]
  465ae8:	eaffffdd 	b	465a64 <_ZN5Trail10BuildPointEib+0x230>
  465aec:	447a0000 	.word	0x447a0000
  465af0:	00000000 	.word	0x00000000
  465af4:	008d3828 	.word	0x008d3828
