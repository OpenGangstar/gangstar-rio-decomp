/* _ZN10SpawnPointC1Eb
 * SpawnPoint::SpawnPoint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12410
 * Address: 0x004c0e4c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 12410
 * Status: analysis listing
 */

004c0e4c <_ZN10SpawnPointC1Eb>:
  4c0e4c:	e92d4070 	push	{r4, r5, r6, lr}
  4c0e50:	e1a04000 	mov	r4, r0
  4c0e54:	ebfc2664 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  4c0e58:	eddf7a17 	flds	s15, [pc, #92]
  4c0e5c:	edc47a20 	fsts	s15, [r4, #128]
  4c0e60:	edc47a1b 	fsts	s15, [r4, #108]
  4c0e64:	edc47a1c 	fsts	s15, [r4, #112]
  4c0e68:	edc47a1d 	fsts	s15, [r4, #116]
  4c0e6c:	edc47a1e 	fsts	s15, [r4, #120]
  4c0e70:	edc47a1f 	fsts	s15, [r4, #124]
  4c0e74:	eef77a00 	fconsts	s15, #112
  4c0e78:	e59f5040 	ldr	r5, [pc, #64]	; 4c0ec0 <_ZN10SpawnPointC1Eb+0x74>
  4c0e7c:	e1a01004 	mov	r1, r4
  4c0e80:	e59f303c 	ldr	r3, [pc, #60]	; 4c0ec4 <_ZN10SpawnPointC1Eb+0x78>
  4c0e84:	e08f5005 	add	r5, pc, r5
  4c0e88:	e59f2038 	ldr	r2, [pc, #56]	; 4c0ec8 <_ZN10SpawnPointC1Eb+0x7c>
  4c0e8c:	e7953003 	ldr	r3, [r5, r3]
  4c0e90:	e7950002 	ldr	r0, [r5, r2]
  4c0e94:	e2832f47 	add	r2, r3, #284	; 0x11c
  4c0e98:	e2833008 	add	r3, r3, #8	; 0x8
  4c0e9c:	e5842004 	str	r2, [r4, #4]
  4c0ea0:	e5843000 	str	r3, [r4]
  4c0ea4:	e3a03000 	mov	r3, #0	; 0x0
  4c0ea8:	edc47a21 	fsts	s15, [r4, #132]
  4c0eac:	e5843090 	str	r3, [r4, #144]
  4c0eb0:	ebffef13 	bl	4bcb04 <_ZN8SpawnMgr3AddEP10SpawnPoint>
  4c0eb4:	e1a00004 	mov	r0, r4
  4c0eb8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c0ebc:	00000000 	.word	0x00000000
  4c0ec0:	009c4620 	.word	0x009c4620
  4c0ec4:	00003054 	.word	0x00003054
  4c0ec8:	000029f4 	.word	0x000029f4
