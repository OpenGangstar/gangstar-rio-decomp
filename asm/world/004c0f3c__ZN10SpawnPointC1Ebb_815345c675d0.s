/* _ZN10SpawnPointC1Ebb
 * SpawnPoint::SpawnPoint(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6295
 * Address: 0x004c0f3c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 6295
 * Status: analysis listing
 */

004c0f3c <_ZN10SpawnPointC1Ebb>:
  4c0f3c:	e92d4010 	push	{r4, lr}
  4c0f40:	e1a01002 	mov	r1, r2
  4c0f44:	e1a04000 	mov	r4, r0
  4c0f48:	ebfc2627 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4c0f4c:	eddf7a13 	flds	s15, [pc, #76]
  4c0f50:	edc47a20 	fsts	s15, [r4, #128]
  4c0f54:	edc47a1b 	fsts	s15, [r4, #108]
  4c0f58:	edc47a1c 	fsts	s15, [r4, #112]
  4c0f5c:	edc47a1d 	fsts	s15, [r4, #116]
  4c0f60:	edc47a1e 	fsts	s15, [r4, #120]
  4c0f64:	edc47a1f 	fsts	s15, [r4, #124]
  4c0f68:	eef77a00 	fconsts	s15, #112
  4c0f6c:	e59f2030 	ldr	r2, [pc, #48]	; 4c0fa4 <_ZN10SpawnPointC1Ebb+0x68>
  4c0f70:	e1a00004 	mov	r0, r4
  4c0f74:	e59f302c 	ldr	r3, [pc, #44]	; 4c0fa8 <_ZN10SpawnPointC1Ebb+0x6c>
  4c0f78:	e08f2002 	add	r2, pc, r2
  4c0f7c:	e7923003 	ldr	r3, [r2, r3]
  4c0f80:	e2832f47 	add	r2, r3, #284	; 0x11c
  4c0f84:	e2833008 	add	r3, r3, #8	; 0x8
  4c0f88:	e5842004 	str	r2, [r4, #4]
  4c0f8c:	e5843000 	str	r3, [r4]
  4c0f90:	e3a03000 	mov	r3, #0	; 0x0
  4c0f94:	edc47a21 	fsts	s15, [r4, #132]
  4c0f98:	e5843090 	str	r3, [r4, #144]
  4c0f9c:	e8bd8010 	pop	{r4, pc}
  4c0fa0:	00000000 	.word	0x00000000
  4c0fa4:	009c452c 	.word	0x009c452c
  4c0fa8:	00003054 	.word	0x00003054
