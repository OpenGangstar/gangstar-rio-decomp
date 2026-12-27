/* _ZN10SpawnPointC2Ebb
 * SpawnPoint::SpawnPoint(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26510
 * Address: 0x004c0ecc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 26510
 * Status: analysis listing
 */

004c0ecc <_ZN10SpawnPointC2Ebb>:
  4c0ecc:	e92d4010 	push	{r4, lr}
  4c0ed0:	e1a01002 	mov	r1, r2
  4c0ed4:	e1a04000 	mov	r4, r0
  4c0ed8:	ebfc2643 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4c0edc:	eddf7a13 	flds	s15, [pc, #76]
  4c0ee0:	edc47a20 	fsts	s15, [r4, #128]
  4c0ee4:	edc47a1b 	fsts	s15, [r4, #108]
  4c0ee8:	edc47a1c 	fsts	s15, [r4, #112]
  4c0eec:	edc47a1d 	fsts	s15, [r4, #116]
  4c0ef0:	edc47a1e 	fsts	s15, [r4, #120]
  4c0ef4:	edc47a1f 	fsts	s15, [r4, #124]
  4c0ef8:	eef77a00 	fconsts	s15, #112
  4c0efc:	e59f2030 	ldr	r2, [pc, #48]	; 4c0f34 <_ZN10SpawnPointC2Ebb+0x68>
  4c0f00:	e1a00004 	mov	r0, r4
  4c0f04:	e59f302c 	ldr	r3, [pc, #44]	; 4c0f38 <_ZN10SpawnPointC2Ebb+0x6c>
  4c0f08:	e08f2002 	add	r2, pc, r2
  4c0f0c:	e7923003 	ldr	r3, [r2, r3]
  4c0f10:	e2832f47 	add	r2, r3, #284	; 0x11c
  4c0f14:	e2833008 	add	r3, r3, #8	; 0x8
  4c0f18:	e5842004 	str	r2, [r4, #4]
  4c0f1c:	e5843000 	str	r3, [r4]
  4c0f20:	e3a03000 	mov	r3, #0	; 0x0
  4c0f24:	edc47a21 	fsts	s15, [r4, #132]
  4c0f28:	e5843090 	str	r3, [r4, #144]
  4c0f2c:	e8bd8010 	pop	{r4, pc}
  4c0f30:	00000000 	.word	0x00000000
  4c0f34:	009c459c 	.word	0x009c459c
  4c0f38:	00003054 	.word	0x00003054
