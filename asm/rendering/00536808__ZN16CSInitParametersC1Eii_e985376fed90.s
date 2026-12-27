/* _ZN16CSInitParametersC1Eii
 * CSInitParameters::CSInitParameters(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32296
 * Address: 0x00536808  Size: 0x28c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CSInitParameters
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32296
 * Status: analysis listing
 */

00536808 <_ZN16CSInitParametersC1Eii>:
  536808:	eeb77a00 	fconsts	s14, #112
  53680c:	eddf7a95 	flds	s15, [pc, #596]
  536810:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  536814:	ed2d8b02 	vstmdb	sp!, {d8}
  536818:	e59f326c 	ldr	r3, [pc, #620]	; 536a8c <_ZN16CSInitParametersC1Eii+0x284>
  53681c:	e1a08002 	mov	r8, r2
  536820:	e59f2268 	ldr	r2, [pc, #616]	; 536a90 <_ZN16CSInitParametersC1Eii+0x288>
  536824:	e08f3003 	add	r3, pc, r3
  536828:	e1a04000 	mov	r4, r0
  53682c:	e3a00000 	mov	r0, #0	; 0x0
  536830:	e284cf7a 	add	ip, r4, #488	; 0x1e8
  536834:	e793e002 	ldr	lr, [r3, r2]
  536838:	e1a05000 	mov	r5, r0
  53683c:	e2842058 	add	r2, r4, #88	; 0x58
  536840:	e3e06000 	mvn	r6, #0	; 0x0
  536844:	e28ee008 	add	lr, lr, #8	; 0x8
  536848:	e3e07000 	mvn	r7, #0	; 0x0
  53684c:	edc47a07 	fsts	s15, [r4, #28]
  536850:	edc47a01 	fsts	s15, [r4, #4]
  536854:	eddf7a84 	flds	s15, [pc, #528]
  536858:	e5840000 	str	r0, [r4]
  53685c:	edc47a05 	fsts	s15, [r4, #20]
  536860:	edc47a04 	fsts	s15, [r4, #16]
  536864:	ed847a03 	fsts	s14, [r4, #12]
  536868:	eddf7a80 	flds	s15, [pc, #512]
  53686c:	ed847a02 	fsts	s14, [r4, #8]
  536870:	edc47a06 	fsts	s15, [r4, #24]
  536874:	e1c260f8 	strd	r6, [r2, #8]
  536878:	e5825010 	str	r5, [r2, #16]
  53687c:	e5825014 	str	r5, [r2, #20]
  536880:	e5825018 	str	r5, [r2, #24]
  536884:	e582501c 	str	r5, [r2, #28]
  536888:	e5825020 	str	r5, [r2, #32]
  53688c:	e482e028 	str	lr, [r2], #40
  536890:	e152000c 	cmp	r2, ip
  536894:	1afffff6 	bne	536874 <_ZN16CSInitParametersC1Eii+0x6c>
  536898:	e1a0300e 	mov	r3, lr
  53689c:	e1a02007 	mov	r2, r7
  5368a0:	e2840f82 	add	r0, r4, #520	; 0x208
  5368a4:	e284efe6 	add	lr, r4, #920	; 0x398
  5368a8:	e1a0c006 	mov	ip, r6
  5368ac:	e580c008 	str	ip, [r0, #8]
  5368b0:	e580200c 	str	r2, [r0, #12]
  5368b4:	e5805010 	str	r5, [r0, #16]
  5368b8:	e5805014 	str	r5, [r0, #20]
  5368bc:	e5805018 	str	r5, [r0, #24]
  5368c0:	e580501c 	str	r5, [r0, #28]
  5368c4:	e5805020 	str	r5, [r0, #32]
  5368c8:	e4803028 	str	r3, [r0], #40
  5368cc:	e150000e 	cmp	r0, lr
  5368d0:	1afffff5 	bne	5368ac <_ZN16CSInitParametersC1Eii+0xa4>
  5368d4:	eeb77a00 	fconsts	s14, #112
  5368d8:	e300e438 	movw	lr, #1080	; 0x438
  5368dc:	e3a06d0f 	mov	r6, #960	; 0x3c0
  5368e0:	e3000408 	movw	r0, #1032	; 0x408
  5368e4:	e084a00e 	add	sl, r4, lr
  5368e8:	e084b006 	add	fp, r4, r6
  5368ec:	e0849000 	add	r9, r4, r0
  5368f0:	e28bb004 	add	fp, fp, #4	; 0x4
  5368f4:	e2899004 	add	r9, r9, #4	; 0x4
  5368f8:	e28aa004 	add	sl, sl, #4	; 0x4
  5368fc:	e784c006 	str	ip, [r4, r6]
  536900:	eddf6a5b 	flds	s13, [pc, #364]
  536904:	e58b2000 	str	r2, [fp]
  536908:	e1a07101 	lsl	r7, r1, #2
  53690c:	e58433b8 	str	r3, [r4, #952]
  536910:	eddf7a55 	flds	s15, [pc, #340]
  536914:	e784c000 	str	ip, [r4, r0]
  536918:	e1a00007 	mov	r0, r7
  53691c:	e58453c8 	str	r5, [r4, #968]
  536920:	e1a06108 	lsl	r6, r8, #2
  536924:	e58453cc 	str	r5, [r4, #972]
  536928:	ed9f8a52 	flds	s16, [pc, #328]
  53692c:	e58453d0 	str	r5, [r4, #976]
  536930:	eddf8a51 	flds	s17, [pc, #324]
  536934:	e58453d4 	str	r5, [r4, #980]
  536938:	e58453d8 	str	r5, [r4, #984]
  53693c:	e5892000 	str	r2, [r9]
  536940:	e784c00e 	str	ip, [r4, lr]
  536944:	e5843400 	str	r3, [r4, #1024]
  536948:	e5845410 	str	r5, [r4, #1040]
  53694c:	e5845414 	str	r5, [r4, #1044]
  536950:	e5845418 	str	r5, [r4, #1048]
  536954:	e584541c 	str	r5, [r4, #1052]
  536958:	e5845420 	str	r5, [r4, #1056]
  53695c:	e58a2000 	str	r2, [sl]
  536960:	edc46a10 	fsts	s13, [r4, #64]
  536964:	ed847a03 	fsts	s14, [r4, #12]
  536968:	ed847a02 	fsts	s14, [r4, #8]
  53696c:	eef66a00 	fconsts	s13, #96
  536970:	e5843430 	str	r3, [r4, #1072]
  536974:	e5845440 	str	r5, [r4, #1088]
  536978:	e3a03014 	mov	r3, #20	; 0x14
  53697c:	e5845444 	str	r5, [r4, #1092]
  536980:	e5843034 	str	r3, [r4, #52]
  536984:	e3a03001 	mov	r3, #1	; 0x1
  536988:	e5845448 	str	r5, [r4, #1096]
  53698c:	e5843000 	str	r3, [r4]
  536990:	e3a03064 	mov	r3, #100	; 0x64
  536994:	e584544c 	str	r5, [r4, #1100]
  536998:	e5845450 	str	r5, [r4, #1104]
  53699c:	e5845030 	str	r5, [r4, #48]
  5369a0:	eeb17a04 	fconsts	s14, #20
  5369a4:	edc46a0e 	fsts	s13, [r4, #56]
  5369a8:	eddf6a2e 	flds	s13, [pc, #184]
  5369ac:	edc46a01 	fsts	s13, [r4, #4]
  5369b0:	ed847a0f 	fsts	s14, [r4, #60]
  5369b4:	edc47a04 	fsts	s15, [r4, #16]
  5369b8:	e5841050 	str	r1, [r4, #80]
  5369bc:	edc47a05 	fsts	s15, [r4, #20]
  5369c0:	e5843020 	str	r3, [r4, #32]
  5369c4:	eddf7a29 	flds	s15, [pc, #164]
  5369c8:	e3a03032 	mov	r3, #50	; 0x32
  5369cc:	edc47a06 	fsts	s15, [r4, #24]
  5369d0:	e5843024 	str	r3, [r4, #36]
  5369d4:	ebf956fd 	bl	38c5d0 <_Z8VoxAllocj>
  5369d8:	e58401ec 	str	r0, [r4, #492]
  5369dc:	e1a00007 	mov	r0, r7
  5369e0:	ebf956fa 	bl	38c5d0 <_Z8VoxAllocj>
  5369e4:	e58401f0 	str	r0, [r4, #496]
  5369e8:	e1a00007 	mov	r0, r7
  5369ec:	ebf956f7 	bl	38c5d0 <_Z8VoxAllocj>
  5369f0:	ed848a7e 	fsts	s16, [r4, #504]
  5369f4:	edc48a7f 	fsts	s17, [r4, #508]
  5369f8:	e5848200 	str	r8, [r4, #512]
  5369fc:	e58401f4 	str	r0, [r4, #500]
  536a00:	e1a00006 	mov	r0, r6
  536a04:	ebf956f1 	bl	38c5d0 <_Z8VoxAllocj>
  536a08:	e584039c 	str	r0, [r4, #924]
  536a0c:	e1a00006 	mov	r0, r6
  536a10:	ebf956ee 	bl	38c5d0 <_Z8VoxAllocj>
  536a14:	e58403a0 	str	r0, [r4, #928]
  536a18:	e1a00006 	mov	r0, r6
  536a1c:	ebf956eb 	bl	38c5d0 <_Z8VoxAllocj>
  536a20:	eddf7a16 	flds	s15, [pc, #88]
  536a24:	ed848aea 	fsts	s16, [r4, #936]
  536a28:	edc47afd 	fsts	s15, [r4, #1012]
  536a2c:	edc48aeb 	fsts	s17, [r4, #940]
  536a30:	eddf7a13 	flds	s15, [pc, #76]
  536a34:	e5c45464 	strb	r5, [r4, #1124]
  536a38:	edc47afe 	fsts	s15, [r4, #1016]
  536a3c:	e5c453b1 	strb	r5, [r4, #945]
  536a40:	eddf7a10 	flds	s15, [pc, #64]
  536a44:	e5c453fc 	strb	r5, [r4, #1020]
  536a48:	ee173a90 	fmrs	r3, s15
  536a4c:	e5c4542c 	strb	r5, [r4, #1068]
  536a50:	e5c4545c 	strb	r5, [r4, #1116]
  536a54:	e5843460 	str	r3, [r4, #1120]
  536a58:	e58403a4 	str	r0, [r4, #932]
  536a5c:	e1a00004 	mov	r0, r4
  536a60:	ecbd8b02 	vldmia	sp!, {d8}
  536a64:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  536a68:	7f7fffff 	.word	0x7f7fffff
  536a6c:	43b40000 	.word	0x43b40000
  536a70:	00000000 	.word	0x00000000
  536a74:	3d23d70a 	.word	0x3d23d70a
  536a78:	3ee66666 	.word	0x3ee66666
  536a7c:	3f0ccccd 	.word	0x3f0ccccd
  536a80:	3e4ccccd 	.word	0x3e4ccccd
  536a84:	3e99999a 	.word	0x3e99999a
  536a88:	3dcccccd 	.word	0x3dcccccd
  536a8c:	0094ec80 	.word	0x0094ec80
  536a90:	00001950 	.word	0x00001950
