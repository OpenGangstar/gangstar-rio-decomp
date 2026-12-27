/* _ZN6ParrotD0Ev
 * Parrot::~Parrot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34835
 * Address: 0x0051a83c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34835
 * Status: analysis listing
 */

0051a83c <_ZN6ParrotD0Ev>:
  51a83c:	e92d4070 	push	{r4, r5, r6, lr}
  51a840:	e59f505c 	ldr	r5, [pc, #92]	; 51a8a4 <_ZN6ParrotD0Ev+0x68>
  51a844:	e59f305c 	ldr	r3, [pc, #92]	; 51a8a8 <_ZN6ParrotD0Ev+0x6c>
  51a848:	e1a04000 	mov	r4, r0
  51a84c:	e08f5005 	add	r5, pc, r5
  51a850:	e2800e11 	add	r0, r0, #272	; 0x110
  51a854:	e7953003 	ldr	r3, [r5, r3]
  51a858:	e2832e16 	add	r2, r3, #352	; 0x160
  51a85c:	e2833008 	add	r3, r3, #8	; 0x8
  51a860:	e5842004 	str	r2, [r4, #4]
  51a864:	e5843000 	str	r3, [r4]
  51a868:	eb0ff7e2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  51a86c:	e59f3038 	ldr	r3, [pc, #56]	; 51a8ac <_ZN6ParrotD0Ev+0x70>
  51a870:	e2840074 	add	r0, r4, #116	; 0x74
  51a874:	e7953003 	ldr	r3, [r5, r3]
  51a878:	e2832e16 	add	r2, r3, #352	; 0x160
  51a87c:	e2833008 	add	r3, r3, #8	; 0x8
  51a880:	e5842004 	str	r2, [r4, #4]
  51a884:	e5843000 	str	r3, [r4]
  51a888:	ebfb2362 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51a88c:	e1a00004 	mov	r0, r4
  51a890:	ebfac033 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51a894:	e1a00004 	mov	r0, r4
  51a898:	ebf9c771 	bl	38c664 <_ZdlPv>
  51a89c:	e1a00004 	mov	r0, r4
  51a8a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  51a8a4:	0096ac58 	.word	0x0096ac58
  51a8a8:	00001c34 	.word	0x00001c34
  51a8ac:	00002d7c 	.word	0x00002d7c
