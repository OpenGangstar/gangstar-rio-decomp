/* _ZN11LevelObject13isWithinRangeEf
 * LevelObject::isWithinRange(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26064
 * Address: 0x003cd5bc  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 26064
 * Status: analysis listing
 */

003cd5bc <_ZN11LevelObject13isWithinRangeEf>:
  3cd5bc:	e92d4030 	push	{r4, r5, lr}
  3cd5c0:	ed2d8b02 	vstmdb	sp!, {d8}
  3cd5c4:	e24dd014 	sub	sp, sp, #20	; 0x14
  3cd5c8:	ee081a10 	fmsr	s16, r1
  3cd5cc:	e1a05000 	mov	r5, r0
  3cd5d0:	eb04cff3 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3cd5d4:	eb04da77 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  3cd5d8:	e5903000 	ldr	r3, [r0]
  3cd5dc:	e1a0e00f 	mov	lr, pc
  3cd5e0:	e593f0a4 	ldr	pc, [r3, #164]
  3cd5e4:	e1a01005 	mov	r1, r5
  3cd5e8:	e5953000 	ldr	r3, [r5]
  3cd5ec:	e1a04000 	mov	r4, r0
  3cd5f0:	e28d0004 	add	r0, sp, #4	; 0x4
  3cd5f4:	e1a0e00f 	mov	lr, pc
  3cd5f8:	e593f06c 	ldr	pc, [r3, #108]
  3cd5fc:	ed947a01 	flds	s14, [r4, #4]
  3cd600:	eddd7a02 	flds	s15, [sp, #8]
  3cd604:	ee777a67 	fsubs	s15, s14, s15
  3cd608:	edd46a00 	flds	s13, [r4]
  3cd60c:	ed9d7a01 	flds	s14, [sp, #4]
  3cd610:	ed946a02 	flds	s12, [r4, #8]
  3cd614:	ee677aa7 	fmuls	s15, s15, s15
  3cd618:	ee766ac7 	fsubs	s13, s13, s14
  3cd61c:	ed9d7a03 	flds	s14, [sp, #12]
  3cd620:	ee467aa6 	fmacs	s15, s13, s13
  3cd624:	ee367a47 	fsubs	s14, s12, s14
  3cd628:	ee477a07 	fmacs	s15, s14, s14
  3cd62c:	eef17ae7 	fsqrts	s15, s15
  3cd630:	eeb48ae7 	fcmpes	s16, s15
  3cd634:	eef1fa10 	fmstat
  3cd638:	b3a00000 	movlt	r0, #0	; 0x0
  3cd63c:	a3a00001 	movge	r0, #1	; 0x1
  3cd640:	e28dd014 	add	sp, sp, #20	; 0x14
  3cd644:	ecbd8b02 	vldmia	sp!, {d8}
  3cd648:	e8bd8030 	pop	{r4, r5, pc}
