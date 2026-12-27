/* _ZN14TransformationC2Eb
 * Transformation::Transformation(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15485
 * Address: 0x004c878c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15485
 * Status: analysis listing
 */

004c878c <_ZN14TransformationC2Eb>:
  4c878c:	e92d4010 	push	{r4, lr}
  4c8790:	e1a04000 	mov	r4, r0
  4c8794:	ebfc0814 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4c8798:	eddf7a11 	flds	s15, [pc, #68]
  4c879c:	edc47a20 	fsts	s15, [r4, #128]
  4c87a0:	edc47a1b 	fsts	s15, [r4, #108]
  4c87a4:	edc47a1c 	fsts	s15, [r4, #112]
  4c87a8:	edc47a1d 	fsts	s15, [r4, #116]
  4c87ac:	edc47a1e 	fsts	s15, [r4, #120]
  4c87b0:	edc47a1f 	fsts	s15, [r4, #124]
  4c87b4:	eef77a00 	fconsts	s15, #112
  4c87b8:	e59f2028 	ldr	r2, [pc, #40]	; 4c87e8 <_ZN14TransformationC2Eb+0x5c>
  4c87bc:	e1a00004 	mov	r0, r4
  4c87c0:	e59f3024 	ldr	r3, [pc, #36]	; 4c87ec <_ZN14TransformationC2Eb+0x60>
  4c87c4:	e08f2002 	add	r2, pc, r2
  4c87c8:	e7923003 	ldr	r3, [r2, r3]
  4c87cc:	e2832f45 	add	r2, r3, #276	; 0x114
  4c87d0:	e2833008 	add	r3, r3, #8	; 0x8
  4c87d4:	e5842004 	str	r2, [r4, #4]
  4c87d8:	e5843000 	str	r3, [r4]
  4c87dc:	edc47a21 	fsts	s15, [r4, #132]
  4c87e0:	e8bd8010 	pop	{r4, pc}
  4c87e4:	00000000 	.word	0x00000000
  4c87e8:	009bcce0 	.word	0x009bcce0
  4c87ec:	00000824 	.word	0x00000824
