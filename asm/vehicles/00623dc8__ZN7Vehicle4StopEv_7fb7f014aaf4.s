/* _ZN7Vehicle4StopEv
 * Vehicle::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27665
 * Address: 0x00623dc8  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 27665
 * Status: analysis listing
 */

00623dc8 <_ZN7Vehicle4StopEv>:
  623dc8:	e92d4010 	push	{r4, lr}
  623dcc:	e1a04000 	mov	r4, r0
  623dd0:	ebf6a107 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  623dd4:	e3500000 	cmp	r0, #0	; 0x0
  623dd8:	08bd8010 	popeq	{r4, pc}
  623ddc:	e1a00004 	mov	r0, r4
  623de0:	ebf6a096 	bl	3cc040 <_ZN11LevelObject4StopEv>
  623de4:	e5943184 	ldr	r3, [r4, #388]
  623de8:	e5942518 	ldr	r2, [r4, #1304]
  623dec:	eddf7a17 	flds	s15, [pc, #92]
  623df0:	edc47a51 	fsts	s15, [r4, #324]
  623df4:	edc47a52 	fsts	s15, [r4, #328]
  623df8:	e3c22007 	bic	r2, r2, #7	; 0x7
  623dfc:	edc47a53 	fsts	s15, [r4, #332]
  623e00:	e5842518 	str	r2, [r4, #1304]
  623e04:	edc47a4e 	fsts	s15, [r4, #312]
  623e08:	edc47a4f 	fsts	s15, [r4, #316]
  623e0c:	edc47a50 	fsts	s15, [r4, #320]
  623e10:	e5932000 	ldr	r2, [r3]
  623e14:	e3520000 	cmp	r2, #0	; 0x0
  623e18:	0a000005 	beq	623e34 <_ZN7Vehicle4StopEv+0x6c>
  623e1c:	edc37a15 	fsts	s15, [r3, #84]
  623e20:	edc37a16 	fsts	s15, [r3, #88]
  623e24:	e5943184 	ldr	r3, [r4, #388]
  623e28:	e5932000 	ldr	r2, [r3]
  623e2c:	e3520000 	cmp	r2, #0	; 0x0
  623e30:	1dc37a17 	fstsne	s15, [r3, #92]
  623e34:	e1a00004 	mov	r0, r4
  623e38:	e3a01000 	mov	r1, #0	; 0x0
  623e3c:	ebfff121 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  623e40:	eddf7a02 	flds	s15, [pc, #8]
  623e44:	edc47a23 	fsts	s15, [r4, #140]
  623e48:	edc47a22 	fsts	s15, [r4, #136]
  623e4c:	e8bd8010 	pop	{r4, pc}
  623e50:	00000000 	.word	0x00000000
