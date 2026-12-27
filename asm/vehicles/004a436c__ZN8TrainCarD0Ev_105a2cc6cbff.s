/* _ZN8TrainCarD0Ev
 * TrainCar::~TrainCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16367
 * Address: 0x004a436c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16367
 * Status: analysis listing
 */

004a436c <_ZN8TrainCarD0Ev>:
  4a436c:	e59f2040 	ldr	r2, [pc, #64]	; 4a43b4 <_ZN8TrainCarD0Ev+0x48>
  4a4370:	e59f3040 	ldr	r3, [pc, #64]	; 4a43b8 <_ZN8TrainCarD0Ev+0x4c>
  4a4374:	e08f2002 	add	r2, pc, r2
  4a4378:	e92d4010 	push	{r4, lr}
  4a437c:	e7923003 	ldr	r3, [r2, r3]
  4a4380:	e1a04000 	mov	r4, r0
  4a4384:	e2800074 	add	r0, r0, #116	; 0x74
  4a4388:	e2832e16 	add	r2, r3, #352	; 0x160
  4a438c:	e2833008 	add	r3, r3, #8	; 0x8
  4a4390:	e5842004 	str	r2, [r4, #4]
  4a4394:	e5843000 	str	r3, [r4]
  4a4398:	ebfcfc9e 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a439c:	e1a00004 	mov	r0, r4
  4a43a0:	ebfc996f 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a43a4:	e1a00004 	mov	r0, r4
  4a43a8:	ebfba0ad 	bl	38c664 <_ZdlPv>
  4a43ac:	e1a00004 	mov	r0, r4
  4a43b0:	e8bd8010 	pop	{r4, pc}
  4a43b4:	009e1130 	.word	0x009e1130
  4a43b8:	00002d7c 	.word	0x00002d7c
