/* _ZN9EngineCarD1Ev
 * EngineCar::~EngineCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11441
 * Address: 0x004a43e8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11441
 * Status: analysis listing
 */

004a43e8 <_ZN9EngineCarD1Ev>:
  4a43e8:	e92d4070 	push	{r4, r5, r6, lr}
  4a43ec:	e59f5060 	ldr	r5, [pc, #96]	; 4a4454 <_ZN9EngineCarD1Ev+0x6c>
  4a43f0:	e59f3060 	ldr	r3, [pc, #96]	; 4a4458 <_ZN9EngineCarD1Ev+0x70>
  4a43f4:	e1a04000 	mov	r4, r0
  4a43f8:	e08f5005 	add	r5, pc, r5
  4a43fc:	e5900170 	ldr	r0, [r0, #368]
  4a4400:	e7953003 	ldr	r3, [r5, r3]
  4a4404:	e3500000 	cmp	r0, #0	; 0x0
  4a4408:	e2832f5d 	add	r2, r3, #372	; 0x174
  4a440c:	e2833008 	add	r3, r3, #8	; 0x8
  4a4410:	e5842004 	str	r2, [r4, #4]
  4a4414:	e5843000 	str	r3, [r4]
  4a4418:	0a000001 	beq	4a4424 <_ZN9EngineCarD1Ev+0x3c>
  4a441c:	e3a01000 	mov	r1, #0	; 0x0
  4a4420:	ebfb9fd6 	bl	38c380 <_Z10CustomFreePvi>
  4a4424:	e59f3030 	ldr	r3, [pc, #48]	; 4a445c <_ZN9EngineCarD1Ev+0x74>
  4a4428:	e2840074 	add	r0, r4, #116	; 0x74
  4a442c:	e7953003 	ldr	r3, [r5, r3]
  4a4430:	e2832e16 	add	r2, r3, #352	; 0x160
  4a4434:	e2833008 	add	r3, r3, #8	; 0x8
  4a4438:	e5842004 	str	r2, [r4, #4]
  4a443c:	e5843000 	str	r3, [r4]
  4a4440:	ebfcfc74 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a4444:	e1a00004 	mov	r0, r4
  4a4448:	ebfc9945 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a444c:	e1a00004 	mov	r0, r4
  4a4450:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a4454:	009e10ac 	.word	0x009e10ac
  4a4458:	000048e0 	.word	0x000048e0
  4a445c:	00002d7c 	.word	0x00002d7c
