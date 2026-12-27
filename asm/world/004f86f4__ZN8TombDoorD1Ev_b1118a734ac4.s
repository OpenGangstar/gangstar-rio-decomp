/* _ZN8TombDoorD1Ev
 * TombDoor::~TombDoor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12630
 * Address: 0x004f86f4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12630
 * Status: analysis listing
 */

004f86f4 <_ZN8TombDoorD1Ev>:
  4f86f4:	e59f2038 	ldr	r2, [pc, #56]	; 4f8734 <_ZN8TombDoorD1Ev+0x40>
  4f86f8:	e59f3038 	ldr	r3, [pc, #56]	; 4f8738 <_ZN8TombDoorD1Ev+0x44>
  4f86fc:	e08f2002 	add	r2, pc, r2
  4f8700:	e92d4010 	push	{r4, lr}
  4f8704:	e7923003 	ldr	r3, [r2, r3]
  4f8708:	e1a04000 	mov	r4, r0
  4f870c:	e2800074 	add	r0, r0, #116	; 0x74
  4f8710:	e2832e16 	add	r2, r3, #352	; 0x160
  4f8714:	e2833008 	add	r3, r3, #8	; 0x8
  4f8718:	e5842004 	str	r2, [r4, #4]
  4f871c:	e5843000 	str	r3, [r4]
  4f8720:	ebfbabbc 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4f8724:	e1a00004 	mov	r0, r4
  4f8728:	ebfb488d 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4f872c:	e1a00004 	mov	r0, r4
  4f8730:	e8bd8010 	pop	{r4, pc}
  4f8734:	0098cda8 	.word	0x0098cda8
  4f8738:	00002d7c 	.word	0x00002d7c
