/* _ZN10SpawnPoint11SetRotationERKN6glitch4core8vector3dIfEE
 * SpawnPoint::SetRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8890
 * Address: 0x004af3c8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 8890
 * Status: analysis listing
 */

004af3c8 <_ZN10SpawnPoint11SetRotationERKN6glitch4core8vector3dIfEE>:
  4af3c8:	e92d4010 	push	{r4, lr}
  4af3cc:	eddf7a16 	flds	s15, [pc, #88]
  4af3d0:	ed917a02 	flds	s14, [r1, #8]
  4af3d4:	ee276a27 	fmuls	s12, s14, s15
  4af3d8:	edd16a00 	flds	s13, [r1]
  4af3dc:	ed917a01 	flds	s14, [r1, #4]
  4af3e0:	e24dd010 	sub	sp, sp, #16	; 0x10
  4af3e4:	e1a04000 	mov	r4, r0
  4af3e8:	e1a0000d 	mov	r0, sp
  4af3ec:	ee163a10 	fmrs	r3, s12
  4af3f0:	ee266aa7 	fmuls	s12, s13, s15
  4af3f4:	ee676a27 	fmuls	s13, s14, s15
  4af3f8:	ee161a10 	fmrs	r1, s12
  4af3fc:	ee162a90 	fmrs	r2, s13
  4af400:	ebffce32 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4af404:	eddd7a00 	flds	s15, [sp]
  4af408:	edc47a1e 	fsts	s15, [r4, #120]
  4af40c:	eddd7a01 	flds	s15, [sp, #4]
  4af410:	edc47a1f 	fsts	s15, [r4, #124]
  4af414:	eddd7a02 	flds	s15, [sp, #8]
  4af418:	edc47a20 	fsts	s15, [r4, #128]
  4af41c:	eddd7a03 	flds	s15, [sp, #12]
  4af420:	edc47a21 	fsts	s15, [r4, #132]
  4af424:	e28dd010 	add	sp, sp, #16	; 0x10
  4af428:	e8bd8010 	pop	{r4, pc}
  4af42c:	3c8efa35 	.word	0x3c8efa35
