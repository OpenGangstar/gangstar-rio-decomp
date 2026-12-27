/* _ZN5JesusD0Ev
 * Jesus::~Jesus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12950
 * Address: 0x004f8694  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12950
 * Status: analysis listing
 */

004f8694 <_ZN5JesusD0Ev>:
  4f8694:	e59f2040 	ldr	r2, [pc, #64]	; 4f86dc <_ZN5JesusD0Ev+0x48>
  4f8698:	e59f3040 	ldr	r3, [pc, #64]	; 4f86e0 <_ZN5JesusD0Ev+0x4c>
  4f869c:	e08f2002 	add	r2, pc, r2
  4f86a0:	e92d4010 	push	{r4, lr}
  4f86a4:	e7923003 	ldr	r3, [r2, r3]
  4f86a8:	e1a04000 	mov	r4, r0
  4f86ac:	e2800074 	add	r0, r0, #116	; 0x74
  4f86b0:	e2832e16 	add	r2, r3, #352	; 0x160
  4f86b4:	e2833008 	add	r3, r3, #8	; 0x8
  4f86b8:	e5842004 	str	r2, [r4, #4]
  4f86bc:	e5843000 	str	r3, [r4]
  4f86c0:	ebfbabd4 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4f86c4:	e1a00004 	mov	r0, r4
  4f86c8:	ebfb48a5 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4f86cc:	e1a00004 	mov	r0, r4
  4f86d0:	ebfa4fe3 	bl	38c664 <_ZdlPv>
  4f86d4:	e1a00004 	mov	r0, r4
  4f86d8:	e8bd8010 	pop	{r4, pc}
  4f86dc:	0098ce08 	.word	0x0098ce08
  4f86e0:	00002d7c 	.word	0x00002d7c
