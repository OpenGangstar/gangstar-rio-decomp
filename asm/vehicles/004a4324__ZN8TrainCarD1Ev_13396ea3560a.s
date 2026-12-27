/* _ZN8TrainCarD1Ev
 * TrainCar::~TrainCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9786
 * Address: 0x004a4324  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9786
 * Status: analysis listing
 */

004a4324 <_ZN8TrainCarD1Ev>:
  4a4324:	e59f2038 	ldr	r2, [pc, #56]	; 4a4364 <_ZN8TrainCarD1Ev+0x40>
  4a4328:	e59f3038 	ldr	r3, [pc, #56]	; 4a4368 <_ZN8TrainCarD1Ev+0x44>
  4a432c:	e08f2002 	add	r2, pc, r2
  4a4330:	e92d4010 	push	{r4, lr}
  4a4334:	e7923003 	ldr	r3, [r2, r3]
  4a4338:	e1a04000 	mov	r4, r0
  4a433c:	e2800074 	add	r0, r0, #116	; 0x74
  4a4340:	e2832e16 	add	r2, r3, #352	; 0x160
  4a4344:	e2833008 	add	r3, r3, #8	; 0x8
  4a4348:	e5842004 	str	r2, [r4, #4]
  4a434c:	e5843000 	str	r3, [r4]
  4a4350:	ebfcfcb0 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a4354:	e1a00004 	mov	r0, r4
  4a4358:	ebfc9981 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a435c:	e1a00004 	mov	r0, r4
  4a4360:	e8bd8010 	pop	{r4, pc}
  4a4364:	009e1178 	.word	0x009e1178
  4a4368:	00002d7c 	.word	0x00002d7c
