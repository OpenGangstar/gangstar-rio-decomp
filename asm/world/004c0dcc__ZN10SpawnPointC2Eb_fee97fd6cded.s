/* _ZN10SpawnPointC2Eb
 * SpawnPoint::SpawnPoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27966
 * Address: 0x004c0dcc  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 27966
 * Status: analysis listing
 */

004c0dcc <_ZN10SpawnPointC2Eb>:
  4c0dcc:	e92d4070 	push	{r4, r5, r6, lr}
  4c0dd0:	e1a04000 	mov	r4, r0
  4c0dd4:	ebfc2684 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4c0dd8:	eddf7a17 	flds	s15, [pc, #92]
  4c0ddc:	edc47a20 	fsts	s15, [r4, #128]
  4c0de0:	edc47a1b 	fsts	s15, [r4, #108]
  4c0de4:	edc47a1c 	fsts	s15, [r4, #112]
  4c0de8:	edc47a1d 	fsts	s15, [r4, #116]
  4c0dec:	edc47a1e 	fsts	s15, [r4, #120]
  4c0df0:	edc47a1f 	fsts	s15, [r4, #124]
  4c0df4:	eef77a00 	fconsts	s15, #112
  4c0df8:	e59f5040 	ldr	r5, [pc, #64]	; 4c0e40 <_ZN10SpawnPointC2Eb+0x74>
  4c0dfc:	e1a01004 	mov	r1, r4
  4c0e00:	e59f303c 	ldr	r3, [pc, #60]	; 4c0e44 <_ZN10SpawnPointC2Eb+0x78>
  4c0e04:	e08f5005 	add	r5, pc, r5
  4c0e08:	e59f2038 	ldr	r2, [pc, #56]	; 4c0e48 <_ZN10SpawnPointC2Eb+0x7c>
  4c0e0c:	e7953003 	ldr	r3, [r5, r3]
  4c0e10:	e7950002 	ldr	r0, [r5, r2]
  4c0e14:	e2832f47 	add	r2, r3, #284	; 0x11c
  4c0e18:	e2833008 	add	r3, r3, #8	; 0x8
  4c0e1c:	e5842004 	str	r2, [r4, #4]
  4c0e20:	e5843000 	str	r3, [r4]
  4c0e24:	e3a03000 	mov	r3, #0	; 0x0
  4c0e28:	edc47a21 	fsts	s15, [r4, #132]
  4c0e2c:	e5843090 	str	r3, [r4, #144]
  4c0e30:	ebffef33 	bl	4bcb04 <_ZN8SpawnMgr3AddEP10SpawnPoint>
  4c0e34:	e1a00004 	mov	r0, r4
  4c0e38:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c0e3c:	00000000 	.word	0x00000000
  4c0e40:	009c46a0 	.word	0x009c46a0
  4c0e44:	00003054 	.word	0x00003054
  4c0e48:	000029f4 	.word	0x000029f4
