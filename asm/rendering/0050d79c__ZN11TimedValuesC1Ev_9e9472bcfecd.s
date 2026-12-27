/* _ZN11TimedValuesC1Ev
 * TimedValues::TimedValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36184
 * Address: 0x0050d79c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36184
 * Status: analysis listing
 */

0050d79c <_ZN11TimedValuesC1Ev>:
  50d79c:	e92d4070 	push	{r4, r5, r6, lr}
  50d7a0:	ed2d8b02 	vstmdb	sp!, {d8}
  50d7a4:	e1a04000 	mov	r4, r0
  50d7a8:	ed9f8a3c 	flds	s16, [pc, #240]
  50d7ac:	e3a05000 	mov	r5, #0	; 0x0
  50d7b0:	ed808a09 	fsts	s16, [r0, #36]
  50d7b4:	ed808a0a 	fsts	s16, [r0, #40]
  50d7b8:	ed808a0b 	fsts	s16, [r0, #44]
  50d7bc:	ed808a0c 	fsts	s16, [r0, #48]
  50d7c0:	ed808a0f 	fsts	s16, [r0, #60]
  50d7c4:	ed808a10 	fsts	s16, [r0, #64]
  50d7c8:	ed808a11 	fsts	s16, [r0, #68]
  50d7cc:	ed808a12 	fsts	s16, [r0, #72]
  50d7d0:	ed808a13 	fsts	s16, [r0, #76]
  50d7d4:	ed808a14 	fsts	s16, [r0, #80]
  50d7d8:	ed808a15 	fsts	s16, [r0, #84]
  50d7dc:	ed808a16 	fsts	s16, [r0, #88]
  50d7e0:	ed808a17 	fsts	s16, [r0, #92]
  50d7e4:	ed808a18 	fsts	s16, [r0, #96]
  50d7e8:	ed808a19 	fsts	s16, [r0, #100]
  50d7ec:	ed808a1a 	fsts	s16, [r0, #104]
  50d7f0:	e5805010 	str	r5, [r0, #16]
  50d7f4:	e5805014 	str	r5, [r0, #20]
  50d7f8:	e280006c 	add	r0, r0, #108	; 0x6c
  50d7fc:	e5845018 	str	r5, [r4, #24]
  50d800:	ebfffd91 	bl	50ce4c <_ZN12SkyBoxColorsC1Ev>
  50d804:	e28400a4 	add	r0, r4, #164	; 0xa4
  50d808:	ebfffd08 	bl	50cc30 <_ZN13CubeMapValuesC1Ev>
  50d80c:	e28400b8 	add	r0, r4, #184	; 0xb8
  50d810:	ebfffc6e 	bl	50c9d0 <_ZN10SpecValuesC1Ev>
  50d814:	eef77a00 	fconsts	s15, #112
  50d818:	ed9f7a21 	flds	s14, [pc, #132]
  50d81c:	ed847a14 	fsts	s14, [r4, #80]
  50d820:	ed847a12 	fsts	s14, [r4, #72]
  50d824:	ed847a13 	fsts	s14, [r4, #76]
  50d828:	e3e03000 	mvn	r3, #0	; 0x0
  50d82c:	e3a02000 	mov	r2, #0	; 0x0
  50d830:	e5c43022 	strb	r3, [r4, #34]
  50d834:	ed848a0c 	fsts	s16, [r4, #48]
  50d838:	e5c43023 	strb	r3, [r4, #35]
  50d83c:	e1a00004 	mov	r0, r4
  50d840:	e5c43020 	strb	r3, [r4, #32]
  50d844:	e5c43021 	strb	r3, [r4, #33]
  50d848:	e3a03001 	mov	r3, #1	; 0x1
  50d84c:	e5845000 	str	r5, [r4]
  50d850:	e5c4301c 	strb	r3, [r4, #28]
  50d854:	e3a03000 	mov	r3, #0	; 0x0
  50d858:	eeb67a00 	fconsts	s14, #96
  50d85c:	e1c420f8 	strd	r2, [r4, #8]
  50d860:	edc47a1a 	fsts	s15, [r4, #104]
  50d864:	edc47a09 	fsts	s15, [r4, #36]
  50d868:	edc47a0a 	fsts	s15, [r4, #40]
  50d86c:	edc47a0b 	fsts	s15, [r4, #44]
  50d870:	edc47a0e 	fsts	s15, [r4, #56]
  50d874:	edc47a0d 	fsts	s15, [r4, #52]
  50d878:	edc47a18 	fsts	s15, [r4, #96]
  50d87c:	edc47a19 	fsts	s15, [r4, #100]
  50d880:	ed847a17 	fsts	s14, [r4, #92]
  50d884:	ed847a0f 	fsts	s14, [r4, #60]
  50d888:	ed847a10 	fsts	s14, [r4, #64]
  50d88c:	ed847a11 	fsts	s14, [r4, #68]
  50d890:	ed847a15 	fsts	s14, [r4, #84]
  50d894:	ed847a16 	fsts	s14, [r4, #88]
  50d898:	ecbd8b02 	vldmia	sp!, {d8}
  50d89c:	e8bd8070 	pop	{r4, r5, r6, pc}
  50d8a0:	00000000 	.word	0x00000000
  50d8a4:	3e4ccccd 	.word	0x3e4ccccd
