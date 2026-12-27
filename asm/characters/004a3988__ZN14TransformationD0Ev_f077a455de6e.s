/* _ZN14TransformationD0Ev
 * Transformation::~Transformation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28149
 * Address: 0x004a3988  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28149
 * Status: analysis listing
 */

004a3988 <_ZN14TransformationD0Ev>:
  4a3988:	e59f2034 	ldr	r2, [pc, #52]	; 4a39c4 <_ZN14TransformationD0Ev+0x3c>
  4a398c:	e59f3034 	ldr	r3, [pc, #52]	; 4a39c8 <_ZN14TransformationD0Ev+0x40>
  4a3990:	e08f2002 	add	r2, pc, r2
  4a3994:	e92d4010 	push	{r4, lr}
  4a3998:	e7923003 	ldr	r3, [r2, r3]
  4a399c:	e1a04000 	mov	r4, r0
  4a39a0:	e2832f45 	add	r2, r3, #276	; 0x114
  4a39a4:	e2833008 	add	r3, r3, #8	; 0x8
  4a39a8:	e5802004 	str	r2, [r0, #4]
  4a39ac:	e5803000 	str	r3, [r0]
  4a39b0:	ebfc9beb 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a39b4:	e1a00004 	mov	r0, r4
  4a39b8:	ebfba329 	bl	38c664 <_ZdlPv>
  4a39bc:	e1a00004 	mov	r0, r4
  4a39c0:	e8bd8010 	pop	{r4, pc}
  4a39c4:	009e1b14 	.word	0x009e1b14
  4a39c8:	00000824 	.word	0x00000824
