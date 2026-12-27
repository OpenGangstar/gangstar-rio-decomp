/* _ZN8Airplane4StopEv
 * Airplane::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26250
 * Address: 0x004d423c  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 26250
 * Status: analysis listing
 */

004d423c <_ZN8Airplane4StopEv>:
  4d423c:	e92d4010 	push	{r4, lr}
  4d4240:	e1a04000 	mov	r4, r0
  4d4244:	ebfbdfea 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4d4248:	e3500000 	cmp	r0, #0	; 0x0
  4d424c:	08bd8010 	popeq	{r4, pc}
  4d4250:	e1a00004 	mov	r0, r4
  4d4254:	ebfbdf79 	bl	3cc040 <_ZN11LevelObject4StopEv>
  4d4258:	e5943184 	ldr	r3, [r4, #388]
  4d425c:	e5942518 	ldr	r2, [r4, #1304]
  4d4260:	eddf7a15 	flds	s15, [pc, #84]
  4d4264:	edc47a51 	fsts	s15, [r4, #324]
  4d4268:	edc47a52 	fsts	s15, [r4, #328]
  4d426c:	edc47a53 	fsts	s15, [r4, #332]
  4d4270:	e3c22007 	bic	r2, r2, #7	; 0x7
  4d4274:	e5842518 	str	r2, [r4, #1304]
  4d4278:	e1a00004 	mov	r0, r4
  4d427c:	e5932000 	ldr	r2, [r3]
  4d4280:	e3a01000 	mov	r1, #0	; 0x0
  4d4284:	e3520000 	cmp	r2, #0	; 0x0
  4d4288:	1dc37a15 	fstsne	s15, [r3, #84]
  4d428c:	1dc37a16 	fstsne	s15, [r3, #88]
  4d4290:	eb05300c 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  4d4294:	e59432e0 	ldr	r3, [r4, #736]
  4d4298:	eddf7a07 	flds	s15, [pc, #28]
  4d429c:	edc37a0c 	fsts	s15, [r3, #48]
  4d42a0:	e59432e0 	ldr	r3, [r4, #736]
  4d42a4:	edc37a20 	fsts	s15, [r3, #128]
  4d42a8:	e59432e0 	ldr	r3, [r4, #736]
  4d42ac:	edc37a34 	fsts	s15, [r3, #208]
  4d42b0:	e59432e0 	ldr	r3, [r4, #736]
  4d42b4:	edc37a48 	fsts	s15, [r3, #288]
  4d42b8:	e8bd8010 	pop	{r4, pc}
  4d42bc:	00000000 	.word	0x00000000
