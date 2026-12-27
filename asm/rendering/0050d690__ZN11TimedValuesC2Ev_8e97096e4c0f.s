/* _ZN11TimedValuesC2Ev
 * TimedValues::TimedValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32094
 * Address: 0x0050d690  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32094
 * Status: analysis listing
 */

0050d690 <_ZN11TimedValuesC2Ev>:
  50d690:	e92d4070 	push	{r4, r5, r6, lr}
  50d694:	ed2d8b02 	vstmdb	sp!, {d8}
  50d698:	e1a04000 	mov	r4, r0
  50d69c:	ed9f8a3c 	flds	s16, [pc, #240]
  50d6a0:	e3a05000 	mov	r5, #0	; 0x0
  50d6a4:	ed808a09 	fsts	s16, [r0, #36]
  50d6a8:	ed808a0a 	fsts	s16, [r0, #40]
  50d6ac:	ed808a0b 	fsts	s16, [r0, #44]
  50d6b0:	ed808a0c 	fsts	s16, [r0, #48]
  50d6b4:	ed808a0f 	fsts	s16, [r0, #60]
  50d6b8:	ed808a10 	fsts	s16, [r0, #64]
  50d6bc:	ed808a11 	fsts	s16, [r0, #68]
  50d6c0:	ed808a12 	fsts	s16, [r0, #72]
  50d6c4:	ed808a13 	fsts	s16, [r0, #76]
  50d6c8:	ed808a14 	fsts	s16, [r0, #80]
  50d6cc:	ed808a15 	fsts	s16, [r0, #84]
  50d6d0:	ed808a16 	fsts	s16, [r0, #88]
  50d6d4:	ed808a17 	fsts	s16, [r0, #92]
  50d6d8:	ed808a18 	fsts	s16, [r0, #96]
  50d6dc:	ed808a19 	fsts	s16, [r0, #100]
  50d6e0:	ed808a1a 	fsts	s16, [r0, #104]
  50d6e4:	e5805010 	str	r5, [r0, #16]
  50d6e8:	e5805014 	str	r5, [r0, #20]
  50d6ec:	e280006c 	add	r0, r0, #108	; 0x6c
  50d6f0:	e5845018 	str	r5, [r4, #24]
  50d6f4:	ebfffdd4 	bl	50ce4c <_ZN12SkyBoxColorsC1Ev>
  50d6f8:	e28400a4 	add	r0, r4, #164	; 0xa4
  50d6fc:	ebfffd4b 	bl	50cc30 <_ZN13CubeMapValuesC1Ev>
  50d700:	e28400b8 	add	r0, r4, #184	; 0xb8
  50d704:	ebfffcb1 	bl	50c9d0 <_ZN10SpecValuesC1Ev>
  50d708:	eef77a00 	fconsts	s15, #112
  50d70c:	ed9f7a21 	flds	s14, [pc, #132]
  50d710:	ed847a14 	fsts	s14, [r4, #80]
  50d714:	ed847a12 	fsts	s14, [r4, #72]
  50d718:	ed847a13 	fsts	s14, [r4, #76]
  50d71c:	e3e03000 	mvn	r3, #0	; 0x0
  50d720:	e3a02000 	mov	r2, #0	; 0x0
  50d724:	e5c43022 	strb	r3, [r4, #34]
  50d728:	ed848a0c 	fsts	s16, [r4, #48]
  50d72c:	e5c43023 	strb	r3, [r4, #35]
  50d730:	e1a00004 	mov	r0, r4
  50d734:	e5c43020 	strb	r3, [r4, #32]
  50d738:	e5c43021 	strb	r3, [r4, #33]
  50d73c:	e3a03001 	mov	r3, #1	; 0x1
  50d740:	e5845000 	str	r5, [r4]
  50d744:	e5c4301c 	strb	r3, [r4, #28]
  50d748:	e3a03000 	mov	r3, #0	; 0x0
  50d74c:	eeb67a00 	fconsts	s14, #96
  50d750:	e1c420f8 	strd	r2, [r4, #8]
  50d754:	edc47a1a 	fsts	s15, [r4, #104]
  50d758:	edc47a09 	fsts	s15, [r4, #36]
  50d75c:	edc47a0a 	fsts	s15, [r4, #40]
  50d760:	edc47a0b 	fsts	s15, [r4, #44]
  50d764:	edc47a0e 	fsts	s15, [r4, #56]
  50d768:	edc47a0d 	fsts	s15, [r4, #52]
  50d76c:	edc47a18 	fsts	s15, [r4, #96]
  50d770:	edc47a19 	fsts	s15, [r4, #100]
  50d774:	ed847a17 	fsts	s14, [r4, #92]
  50d778:	ed847a0f 	fsts	s14, [r4, #60]
  50d77c:	ed847a10 	fsts	s14, [r4, #64]
  50d780:	ed847a11 	fsts	s14, [r4, #68]
  50d784:	ed847a15 	fsts	s14, [r4, #84]
  50d788:	ed847a16 	fsts	s14, [r4, #88]
  50d78c:	ecbd8b02 	vldmia	sp!, {d8}
  50d790:	e8bd8070 	pop	{r4, r5, r6, pc}
  50d794:	00000000 	.word	0x00000000
  50d798:	3e4ccccd 	.word	0x3e4ccccd
