/* _ZN6ParrotD1Ev
 * Parrot::~Parrot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23465
 * Address: 0x0051a7d0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23465
 * Status: analysis listing
 */

0051a7d0 <_ZN6ParrotD1Ev>:
  51a7d0:	e92d4070 	push	{r4, r5, r6, lr}
  51a7d4:	e59f5054 	ldr	r5, [pc, #84]	; 51a830 <_ZN6ParrotD1Ev+0x60>
  51a7d8:	e59f3054 	ldr	r3, [pc, #84]	; 51a834 <_ZN6ParrotD1Ev+0x64>
  51a7dc:	e1a04000 	mov	r4, r0
  51a7e0:	e08f5005 	add	r5, pc, r5
  51a7e4:	e2800e11 	add	r0, r0, #272	; 0x110
  51a7e8:	e7953003 	ldr	r3, [r5, r3]
  51a7ec:	e2832e16 	add	r2, r3, #352	; 0x160
  51a7f0:	e2833008 	add	r3, r3, #8	; 0x8
  51a7f4:	e5842004 	str	r2, [r4, #4]
  51a7f8:	e5843000 	str	r3, [r4]
  51a7fc:	eb0ff7fd 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  51a800:	e59f3030 	ldr	r3, [pc, #48]	; 51a838 <_ZN6ParrotD1Ev+0x68>
  51a804:	e2840074 	add	r0, r4, #116	; 0x74
  51a808:	e7953003 	ldr	r3, [r5, r3]
  51a80c:	e2832e16 	add	r2, r3, #352	; 0x160
  51a810:	e2833008 	add	r3, r3, #8	; 0x8
  51a814:	e5842004 	str	r2, [r4, #4]
  51a818:	e5843000 	str	r3, [r4]
  51a81c:	ebfb237d 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51a820:	e1a00004 	mov	r0, r4
  51a824:	ebfac04e 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51a828:	e1a00004 	mov	r0, r4
  51a82c:	e8bd8070 	pop	{r4, r5, r6, pc}
  51a830:	0096acc4 	.word	0x0096acc4
  51a834:	00001c34 	.word	0x00001c34
  51a838:	00002d7c 	.word	0x00002d7c
