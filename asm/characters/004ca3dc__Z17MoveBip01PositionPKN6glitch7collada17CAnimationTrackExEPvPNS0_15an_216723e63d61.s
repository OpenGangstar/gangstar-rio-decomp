/* _Z17MoveBip01PositionPKN6glitch7collada17CAnimationTrackExEPvPNS0_15animation_track15CApplicatorInfoENS0_27SAnimationTrackHandlingTypeES4_S4_
 * MoveBip01Position(glitch::collada::CAnimationTrackEx const*, void*, glitch::collada::animation_track::CApplicatorInfo*, glitch::collada::SAnimationTrackHandlingType, void*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17406
 * Address: 0x004ca3dc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:MoveBip01Position
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17406
 * Status: analysis listing
 */

004ca3dc <_Z17MoveBip01PositionPKN6glitch7collada17CAnimationTrackExEPvPNS0_15animation_track15CApplicatorInfoENS0_27SAnimationTrackHandlingTypeES4_S4_>:
  4ca3dc:	e92d4030 	push	{r4, r5, lr}
  4ca3e0:	e24dd014 	sub	sp, sp, #20	; 0x14
  4ca3e4:	e5913000 	ldr	r3, [r1]
  4ca3e8:	e1a00001 	mov	r0, r1
  4ca3ec:	e1a04001 	mov	r4, r1
  4ca3f0:	e59d5020 	ldr	r5, [sp, #32]
  4ca3f4:	e1a0e00f 	mov	lr, pc
  4ca3f8:	e593f0a4 	ldr	pc, [r3, #164]
  4ca3fc:	edd57a02 	flds	s15, [r5, #8]
  4ca400:	edcd7a03 	fsts	s15, [sp, #12]
  4ca404:	edd56a00 	flds	s13, [r5]
  4ca408:	edcd6a01 	fsts	s13, [sp, #4]
  4ca40c:	ed957a01 	flds	s14, [r5, #4]
  4ca410:	ed8d7a02 	fsts	s14, [sp, #8]
  4ca414:	e5943000 	ldr	r3, [r4]
  4ca418:	e28d1004 	add	r1, sp, #4	; 0x4
  4ca41c:	ed906a00 	flds	s12, [r0]
  4ca420:	ee766a86 	fadds	s13, s13, s12
  4ca424:	e1a02000 	mov	r2, r0
  4ca428:	e1a00004 	mov	r0, r4
  4ca42c:	edcd6a01 	fsts	s13, [sp, #4]
  4ca430:	edd26a01 	flds	s13, [r2, #4]
  4ca434:	ee377a26 	fadds	s14, s14, s13
  4ca438:	ed8d7a02 	fsts	s14, [sp, #8]
  4ca43c:	e1a0e00f 	mov	lr, pc
  4ca440:	e593f0a8 	ldr	pc, [r3, #168]
  4ca444:	e28dd014 	add	sp, sp, #20	; 0x14
  4ca448:	e8bd8030 	pop	{r4, r5, pc}
