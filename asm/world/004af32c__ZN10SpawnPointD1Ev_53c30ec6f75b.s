/* _ZN10SpawnPointD1Ev
 * SpawnPoint::~SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1512
 * Address: 0x004af32c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 1512
 * Status: analysis listing
 */

004af32c <_ZN10SpawnPointD1Ev>:
  4af32c:	e59f202c 	ldr	r2, [pc, #44]	; 4af360 <_ZN10SpawnPointD1Ev+0x34>
  4af330:	e59f302c 	ldr	r3, [pc, #44]	; 4af364 <_ZN10SpawnPointD1Ev+0x38>
  4af334:	e08f2002 	add	r2, pc, r2
  4af338:	e92d4010 	push	{r4, lr}
  4af33c:	e7923003 	ldr	r3, [r2, r3]
  4af340:	e1a04000 	mov	r4, r0
  4af344:	e2832f47 	add	r2, r3, #284	; 0x11c
  4af348:	e2833008 	add	r3, r3, #8	; 0x8
  4af34c:	e5802004 	str	r2, [r0, #4]
  4af350:	e5803000 	str	r3, [r0]
  4af354:	ebfc6d82 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4af358:	e1a00004 	mov	r0, r4
  4af35c:	e8bd8010 	pop	{r4, pc}
  4af360:	009d6170 	.word	0x009d6170
  4af364:	00003054 	.word	0x00003054
