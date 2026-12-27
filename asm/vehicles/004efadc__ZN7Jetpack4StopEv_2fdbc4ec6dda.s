/* _ZN7Jetpack4StopEv
 * Jetpack::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33658
 * Address: 0x004efadc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 33658
 * Status: analysis listing
 */

004efadc <_ZN7Jetpack4StopEv>:
  4efadc:	e92d4010 	push	{r4, lr}
  4efae0:	e1a04000 	mov	r4, r0
  4efae4:	ebfb71c2 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4efae8:	e3500000 	cmp	r0, #0	; 0x0
  4efaec:	08bd8010 	popeq	{r4, pc}
  4efaf0:	e1a00004 	mov	r0, r4
  4efaf4:	ebfb7151 	bl	3cc040 <_ZN11LevelObject4StopEv>
  4efaf8:	e5943184 	ldr	r3, [r4, #388]
  4efafc:	e5942518 	ldr	r2, [r4, #1304]
  4efb00:	eddf7a11 	flds	s15, [pc, #68]
  4efb04:	edc47a51 	fsts	s15, [r4, #324]
  4efb08:	edc47a52 	fsts	s15, [r4, #328]
  4efb0c:	edc47a53 	fsts	s15, [r4, #332]
  4efb10:	e3c22007 	bic	r2, r2, #7	; 0x7
  4efb14:	e5842518 	str	r2, [r4, #1304]
  4efb18:	e1a00004 	mov	r0, r4
  4efb1c:	e5932000 	ldr	r2, [r3]
  4efb20:	e3a01000 	mov	r1, #0	; 0x0
  4efb24:	e3520000 	cmp	r2, #0	; 0x0
  4efb28:	1dc37a15 	fstsne	s15, [r3, #84]
  4efb2c:	1dc37a16 	fstsne	s15, [r3, #88]
  4efb30:	eb04c1e4 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  4efb34:	e59432e0 	ldr	r3, [r4, #736]
  4efb38:	eddf7a03 	flds	s15, [pc, #12]
  4efb3c:	edc37a0c 	fsts	s15, [r3, #48]
  4efb40:	e3a03000 	mov	r3, #0	; 0x0
  4efb44:	e5c437e0 	strb	r3, [r4, #2016]
  4efb48:	e8bd8010 	pop	{r4, pc}
  4efb4c:	00000000 	.word	0x00000000
