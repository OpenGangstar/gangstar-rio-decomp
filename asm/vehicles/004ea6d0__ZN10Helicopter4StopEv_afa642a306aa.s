/* _ZN10Helicopter4StopEv
 * Helicopter::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8993
 * Address: 0x004ea6d0  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 8993
 * Status: analysis listing
 */

004ea6d0 <_ZN10Helicopter4StopEv>:
  4ea6d0:	e92d4010 	push	{r4, lr}
  4ea6d4:	e1a04000 	mov	r4, r0
  4ea6d8:	ebfb86c5 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4ea6dc:	e3500000 	cmp	r0, #0	; 0x0
  4ea6e0:	08bd8010 	popeq	{r4, pc}
  4ea6e4:	e1a00004 	mov	r0, r4
  4ea6e8:	ebfb8654 	bl	3cc040 <_ZN11LevelObject4StopEv>
  4ea6ec:	e5943184 	ldr	r3, [r4, #388]
  4ea6f0:	e5942518 	ldr	r2, [r4, #1304]
  4ea6f4:	eddf7a17 	flds	s15, [pc, #92]
  4ea6f8:	edc47a51 	fsts	s15, [r4, #324]
  4ea6fc:	edc47a52 	fsts	s15, [r4, #328]
  4ea700:	edc47a53 	fsts	s15, [r4, #332]
  4ea704:	e3c22007 	bic	r2, r2, #7	; 0x7
  4ea708:	e5842518 	str	r2, [r4, #1304]
  4ea70c:	e1a00004 	mov	r0, r4
  4ea710:	e5932000 	ldr	r2, [r3]
  4ea714:	e3a01000 	mov	r1, #0	; 0x0
  4ea718:	e3520000 	cmp	r2, #0	; 0x0
  4ea71c:	1dc37a15 	fstsne	s15, [r3, #84]
  4ea720:	1dc37a16 	fstsne	s15, [r3, #88]
  4ea724:	eb04d6e7 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  4ea728:	e59432e0 	ldr	r3, [r4, #736]
  4ea72c:	eddf7a09 	flds	s15, [pc, #36]
  4ea730:	edc37a0c 	fsts	s15, [r3, #48]
  4ea734:	e59432e0 	ldr	r3, [r4, #736]
  4ea738:	edc37a20 	fsts	s15, [r3, #128]
  4ea73c:	e59432e0 	ldr	r3, [r4, #736]
  4ea740:	edc37a34 	fsts	s15, [r3, #208]
  4ea744:	e59432e0 	ldr	r3, [r4, #736]
  4ea748:	edc37a48 	fsts	s15, [r3, #288]
  4ea74c:	e3a03000 	mov	r3, #0	; 0x0
  4ea750:	e5c437e0 	strb	r3, [r4, #2016]
  4ea754:	e8bd8010 	pop	{r4, pc}
  4ea758:	00000000 	.word	0x00000000
