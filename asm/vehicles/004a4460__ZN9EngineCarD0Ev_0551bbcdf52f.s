/* _ZN9EngineCarD0Ev
 * EngineCar::~EngineCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26126
 * Address: 0x004a4460  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26126
 * Status: analysis listing
 */

004a4460 <_ZN9EngineCarD0Ev>:
  4a4460:	e92d4070 	push	{r4, r5, r6, lr}
  4a4464:	e59f5068 	ldr	r5, [pc, #104]	; 4a44d4 <_ZN9EngineCarD0Ev+0x74>
  4a4468:	e59f3068 	ldr	r3, [pc, #104]	; 4a44d8 <_ZN9EngineCarD0Ev+0x78>
  4a446c:	e1a04000 	mov	r4, r0
  4a4470:	e08f5005 	add	r5, pc, r5
  4a4474:	e5900170 	ldr	r0, [r0, #368]
  4a4478:	e7953003 	ldr	r3, [r5, r3]
  4a447c:	e3500000 	cmp	r0, #0	; 0x0
  4a4480:	e2832f5d 	add	r2, r3, #372	; 0x174
  4a4484:	e2833008 	add	r3, r3, #8	; 0x8
  4a4488:	e5842004 	str	r2, [r4, #4]
  4a448c:	e5843000 	str	r3, [r4]
  4a4490:	0a000001 	beq	4a449c <_ZN9EngineCarD0Ev+0x3c>
  4a4494:	e3a01000 	mov	r1, #0	; 0x0
  4a4498:	ebfb9fb8 	bl	38c380 <_Z10CustomFreePvi>
  4a449c:	e59f3038 	ldr	r3, [pc, #56]	; 4a44dc <_ZN9EngineCarD0Ev+0x7c>
  4a44a0:	e2840074 	add	r0, r4, #116	; 0x74
  4a44a4:	e7953003 	ldr	r3, [r5, r3]
  4a44a8:	e2832e16 	add	r2, r3, #352	; 0x160
  4a44ac:	e2833008 	add	r3, r3, #8	; 0x8
  4a44b0:	e5842004 	str	r2, [r4, #4]
  4a44b4:	e5843000 	str	r3, [r4]
  4a44b8:	ebfcfc56 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a44bc:	e1a00004 	mov	r0, r4
  4a44c0:	ebfc9927 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a44c4:	e1a00004 	mov	r0, r4
  4a44c8:	ebfba065 	bl	38c664 <_ZdlPv>
  4a44cc:	e1a00004 	mov	r0, r4
  4a44d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a44d4:	009e1034 	.word	0x009e1034
  4a44d8:	000048e0 	.word	0x000048e0
  4a44dc:	00002d7c 	.word	0x00002d7c
