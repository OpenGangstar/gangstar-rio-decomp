/* _ZN14VendingMachineD0Ev
 * VendingMachine::~VendingMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29870
 * Address: 0x005003b0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29870
 * Status: analysis listing
 */

005003b0 <_ZN14VendingMachineD0Ev>:
  5003b0:	e59f2040 	ldr	r2, [pc, #64]	; 5003f8 <_ZN14VendingMachineD0Ev+0x48>
  5003b4:	e59f3040 	ldr	r3, [pc, #64]	; 5003fc <_ZN14VendingMachineD0Ev+0x4c>
  5003b8:	e08f2002 	add	r2, pc, r2
  5003bc:	e92d4010 	push	{r4, lr}
  5003c0:	e7923003 	ldr	r3, [r2, r3]
  5003c4:	e1a04000 	mov	r4, r0
  5003c8:	e2800074 	add	r0, r0, #116	; 0x74
  5003cc:	e2832e16 	add	r2, r3, #352	; 0x160
  5003d0:	e2833008 	add	r3, r3, #8	; 0x8
  5003d4:	e5842004 	str	r2, [r4, #4]
  5003d8:	e5843000 	str	r3, [r4]
  5003dc:	ebfb8c8d 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  5003e0:	e1a00004 	mov	r0, r4
  5003e4:	ebfb295e 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  5003e8:	e1a00004 	mov	r0, r4
  5003ec:	ebfa309c 	bl	38c664 <_ZdlPv>
  5003f0:	e1a00004 	mov	r0, r4
  5003f4:	e8bd8010 	pop	{r4, pc}
  5003f8:	009850ec 	.word	0x009850ec
  5003fc:	00002d7c 	.word	0x00002d7c
