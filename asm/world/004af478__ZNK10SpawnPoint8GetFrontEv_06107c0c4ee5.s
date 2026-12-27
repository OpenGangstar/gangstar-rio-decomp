/* _ZNK10SpawnPoint8GetFrontEv
 * SpawnPoint::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5580
 * Address: 0x004af478  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 5580
 * Status: analysis listing
 */

004af478 <_ZNK10SpawnPoint8GetFrontEv>:
  4af478:	e92d4010 	push	{r4, lr}
  4af47c:	eddf7a0b 	flds	s15, [pc, #44]
  4af480:	e24dd010 	sub	sp, sp, #16	; 0x10
  4af484:	edcd7a03 	fsts	s15, [sp, #12]
  4af488:	edcd7a01 	fsts	s15, [sp, #4]
  4af48c:	eeff7a00 	fconsts	s15, #240
  4af490:	e1a04000 	mov	r4, r0
  4af494:	e2811078 	add	r1, r1, #120	; 0x78
  4af498:	e28d2004 	add	r2, sp, #4	; 0x4
  4af49c:	edcd7a02 	fsts	s15, [sp, #8]
  4af4a0:	ebfb6788 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4af4a4:	e1a00004 	mov	r0, r4
  4af4a8:	e28dd010 	add	sp, sp, #16	; 0x10
  4af4ac:	e8bd8010 	pop	{r4, pc}
  4af4b0:	00000000 	.word	0x00000000
