/* _ZN16PhysicAttributes12GetTriCenterE11TriangleUID
 * PhysicAttributes::GetTriCenter(TriangleUID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34755
 * Address: 0x003d7588  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 34755
 * Status: analysis listing
 */

003d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>:
  3d7588:	e92d4010 	push	{r4, lr}
  3d758c:	eddf7a28 	flds	s15, [pc, #160]
  3d7590:	e24dd028 	sub	sp, sp, #40	; 0x28
  3d7594:	edcd7a03 	fsts	s15, [sp, #12]
  3d7598:	e1a04000 	mov	r4, r0
  3d759c:	e28d2010 	add	r2, sp, #16	; 0x10
  3d75a0:	e1a00001 	mov	r0, r1
  3d75a4:	e28d3004 	add	r3, sp, #4	; 0x4
  3d75a8:	e28d101c 	add	r1, sp, #28	; 0x1c
  3d75ac:	edcd7a07 	fsts	s15, [sp, #28]
  3d75b0:	edcd7a08 	fsts	s15, [sp, #32]
  3d75b4:	edcd7a09 	fsts	s15, [sp, #36]
  3d75b8:	edcd7a04 	fsts	s15, [sp, #16]
  3d75bc:	edcd7a05 	fsts	s15, [sp, #20]
  3d75c0:	edcd7a06 	fsts	s15, [sp, #24]
  3d75c4:	edcd7a01 	fsts	s15, [sp, #4]
  3d75c8:	edcd7a02 	fsts	s15, [sp, #8]
  3d75cc:	ebff2279 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3d75d0:	eddd6a07 	flds	s13, [sp, #28]
  3d75d4:	ed9d6a08 	flds	s12, [sp, #32]
  3d75d8:	eddd5a09 	flds	s11, [sp, #36]
  3d75dc:	ed9d7a04 	flds	s14, [sp, #16]
  3d75e0:	ee367a87 	fadds	s14, s13, s14
  3d75e4:	eddd6a05 	flds	s13, [sp, #20]
  3d75e8:	eddf7a12 	flds	s15, [pc, #72]
  3d75ec:	e1a00004 	mov	r0, r4
  3d75f0:	ee766a26 	fadds	s13, s12, s13
  3d75f4:	ed9d6a06 	flds	s12, [sp, #24]
  3d75f8:	ee356a86 	fadds	s12, s11, s12
  3d75fc:	eddd5a01 	flds	s11, [sp, #4]
  3d7600:	ee377a25 	fadds	s14, s14, s11
  3d7604:	eddd5a02 	flds	s11, [sp, #8]
  3d7608:	ee766aa5 	fadds	s13, s13, s11
  3d760c:	eddd5a03 	flds	s11, [sp, #12]
  3d7610:	ee366a25 	fadds	s12, s12, s11
  3d7614:	ee277a27 	fmuls	s14, s14, s15
  3d7618:	ee266a27 	fmuls	s12, s12, s15
  3d761c:	ed847a00 	fsts	s14, [r4]
  3d7620:	ee667aa7 	fmuls	s15, s13, s15
  3d7624:	ed846a02 	fsts	s12, [r4, #8]
  3d7628:	edc47a01 	fsts	s15, [r4, #4]
  3d762c:	e28dd028 	add	sp, sp, #40	; 0x28
  3d7630:	e8bd8010 	pop	{r4, pc}
  3d7634:	00000000 	.word	0x00000000
  3d7638:	3eaaaaab 	.word	0x3eaaaaab
