/* _ZN8TombDoorD0Ev
 * TombDoor::~TombDoor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19107
 * Address: 0x004f873c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19107
 * Status: analysis listing
 */

004f873c <_ZN8TombDoorD0Ev>:
  4f873c:	e59f2040 	ldr	r2, [pc, #64]	; 4f8784 <_ZN8TombDoorD0Ev+0x48>
  4f8740:	e59f3040 	ldr	r3, [pc, #64]	; 4f8788 <_ZN8TombDoorD0Ev+0x4c>
  4f8744:	e08f2002 	add	r2, pc, r2
  4f8748:	e92d4010 	push	{r4, lr}
  4f874c:	e7923003 	ldr	r3, [r2, r3]
  4f8750:	e1a04000 	mov	r4, r0
  4f8754:	e2800074 	add	r0, r0, #116	; 0x74
  4f8758:	e2832e16 	add	r2, r3, #352	; 0x160
  4f875c:	e2833008 	add	r3, r3, #8	; 0x8
  4f8760:	e5842004 	str	r2, [r4, #4]
  4f8764:	e5843000 	str	r3, [r4]
  4f8768:	ebfbabaa 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4f876c:	e1a00004 	mov	r0, r4
  4f8770:	ebfb487b 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4f8774:	e1a00004 	mov	r0, r4
  4f8778:	ebfa4fb9 	bl	38c664 <_ZdlPv>
  4f877c:	e1a00004 	mov	r0, r4
  4f8780:	e8bd8010 	pop	{r4, pc}
  4f8784:	0098cd60 	.word	0x0098cd60
  4f8788:	00002d7c 	.word	0x00002d7c
