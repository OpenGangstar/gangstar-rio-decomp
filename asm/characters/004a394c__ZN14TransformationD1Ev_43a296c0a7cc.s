/* _ZN14TransformationD1Ev
 * Transformation::~Transformation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2715
 * Address: 0x004a394c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2715
 * Status: analysis listing
 */

004a394c <_ZN14TransformationD1Ev>:
  4a394c:	e59f202c 	ldr	r2, [pc, #44]	; 4a3980 <_ZN14TransformationD1Ev+0x34>
  4a3950:	e59f302c 	ldr	r3, [pc, #44]	; 4a3984 <_ZN14TransformationD1Ev+0x38>
  4a3954:	e08f2002 	add	r2, pc, r2
  4a3958:	e92d4010 	push	{r4, lr}
  4a395c:	e7923003 	ldr	r3, [r2, r3]
  4a3960:	e1a04000 	mov	r4, r0
  4a3964:	e2832f45 	add	r2, r3, #276	; 0x114
  4a3968:	e2833008 	add	r3, r3, #8	; 0x8
  4a396c:	e5802004 	str	r2, [r0, #4]
  4a3970:	e5803000 	str	r3, [r0]
  4a3974:	ebfc9bfa 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a3978:	e1a00004 	mov	r0, r4
  4a397c:	e8bd8010 	pop	{r4, pc}
  4a3980:	009e1b50 	.word	0x009e1b50
  4a3984:	00000824 	.word	0x00000824
