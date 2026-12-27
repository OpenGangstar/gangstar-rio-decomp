/* _ZN10SpawnPointD0Ev
 * SpawnPoint::~SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30766
 * Address: 0x004af368  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 30766
 * Status: analysis listing
 */

004af368 <_ZN10SpawnPointD0Ev>:
  4af368:	e59f2034 	ldr	r2, [pc, #52]	; 4af3a4 <_ZN10SpawnPointD0Ev+0x3c>
  4af36c:	e59f3034 	ldr	r3, [pc, #52]	; 4af3a8 <_ZN10SpawnPointD0Ev+0x40>
  4af370:	e08f2002 	add	r2, pc, r2
  4af374:	e92d4010 	push	{r4, lr}
  4af378:	e7923003 	ldr	r3, [r2, r3]
  4af37c:	e1a04000 	mov	r4, r0
  4af380:	e2832f47 	add	r2, r3, #284	; 0x11c
  4af384:	e2833008 	add	r3, r3, #8	; 0x8
  4af388:	e5802004 	str	r2, [r0, #4]
  4af38c:	e5803000 	str	r3, [r0]
  4af390:	ebfc6d73 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4af394:	e1a00004 	mov	r0, r4
  4af398:	ebfb74b1 	bl	38c664 <_ZdlPv>
  4af39c:	e1a00004 	mov	r0, r4
  4af3a0:	e8bd8010 	pop	{r4, pc}
  4af3a4:	009d6134 	.word	0x009d6134
  4af3a8:	00003054 	.word	0x00003054
