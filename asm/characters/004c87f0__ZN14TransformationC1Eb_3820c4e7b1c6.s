/* _ZN14TransformationC1Eb
 * Transformation::Transformation(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32414
 * Address: 0x004c87f0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32414
 * Status: analysis listing
 */

004c87f0 <_ZN14TransformationC1Eb>:
  4c87f0:	e92d4010 	push	{r4, lr}
  4c87f4:	e1a04000 	mov	r4, r0
  4c87f8:	ebfc07fb 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4c87fc:	eddf7a11 	flds	s15, [pc, #68]
  4c8800:	edc47a20 	fsts	s15, [r4, #128]
  4c8804:	edc47a1b 	fsts	s15, [r4, #108]
  4c8808:	edc47a1c 	fsts	s15, [r4, #112]
  4c880c:	edc47a1d 	fsts	s15, [r4, #116]
  4c8810:	edc47a1e 	fsts	s15, [r4, #120]
  4c8814:	edc47a1f 	fsts	s15, [r4, #124]
  4c8818:	eef77a00 	fconsts	s15, #112
  4c881c:	e59f2028 	ldr	r2, [pc, #40]	; 4c884c <_ZN14TransformationC1Eb+0x5c>
  4c8820:	e1a00004 	mov	r0, r4
  4c8824:	e59f3024 	ldr	r3, [pc, #36]	; 4c8850 <_ZN14TransformationC1Eb+0x60>
  4c8828:	e08f2002 	add	r2, pc, r2
  4c882c:	e7923003 	ldr	r3, [r2, r3]
  4c8830:	e2832f45 	add	r2, r3, #276	; 0x114
  4c8834:	e2833008 	add	r3, r3, #8	; 0x8
  4c8838:	e5842004 	str	r2, [r4, #4]
  4c883c:	e5843000 	str	r3, [r4]
  4c8840:	edc47a21 	fsts	s15, [r4, #132]
  4c8844:	e8bd8010 	pop	{r4, pc}
  4c8848:	00000000 	.word	0x00000000
  4c884c:	009bcc7c 	.word	0x009bcc7c
  4c8850:	00000824 	.word	0x00000824
