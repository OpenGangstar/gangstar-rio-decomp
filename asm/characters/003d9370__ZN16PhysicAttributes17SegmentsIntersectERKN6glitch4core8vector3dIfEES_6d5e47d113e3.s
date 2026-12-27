/* _ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_
 * PhysicAttributes::SegmentsIntersect(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31697
 * Address: 0x003d9370  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 31697
 * Status: analysis listing
 */

003d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>:
  3d9370:	edd07a00 	flds	s15, [r0]
  3d9374:	ed916a00 	flds	s12, [r1]
  3d9378:	eef47a46 	fcmps	s15, s12
  3d937c:	eef1fa10 	fmstat
  3d9380:	1a000006 	bne	3d93a0 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x30>
  3d9384:	edd06a01 	flds	s13, [r0, #4]
  3d9388:	ed917a01 	flds	s14, [r1, #4]
  3d938c:	eef46a47 	fcmps	s13, s14
  3d9390:	eef1fa10 	fmstat
  3d9394:	1a000001 	bne	3d93a0 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x30>
  3d9398:	e3a00000 	mov	r0, #0	; 0x0
  3d939c:	e12fff1e 	bx	lr
  3d93a0:	edd26a00 	flds	s13, [r2]
  3d93a4:	ed937a00 	flds	s14, [r3]
  3d93a8:	eef46a47 	fcmps	s13, s14
  3d93ac:	eef1fa10 	fmstat
  3d93b0:	0a000023 	beq	3d9444 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0xd4>
  3d93b4:	edd25a01 	flds	s11, [r2, #4]
  3d93b8:	ed935a01 	flds	s10, [r3, #4]
  3d93bc:	ee774a66 	fsubs	s9, s14, s13
  3d93c0:	ed904a01 	flds	s8, [r0, #4]
  3d93c4:	ed913a01 	flds	s6, [r1, #4]
  3d93c8:	ee333a44 	fsubs	s6, s6, s8
  3d93cc:	ee247a83 	fmuls	s14, s9, s6
  3d93d0:	ee753a65 	fsubs	s7, s10, s11
  3d93d4:	ee366a67 	fsubs	s12, s12, s15
  3d93d8:	ee137a86 	fmscs	s14, s7, s12
  3d93dc:	ee777ae6 	fsubs	s15, s15, s13
  3d93e0:	ee235a27 	fmuls	s10, s6, s15
  3d93e4:	ee637aa7 	fmuls	s15, s7, s15
  3d93e8:	ee745a65 	fsubs	s11, s8, s11
  3d93ec:	eeb57a40 	fcmpzs	s14
  3d93f0:	ee165a25 	fmscs	s10, s12, s11
  3d93f4:	eef1fa10 	fmstat
  3d93f8:	ee547aa5 	fmscs	s15, s9, s11
  3d93fc:	0a000017 	beq	3d9460 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0xf0>
  3d9400:	eec77a87 	fdivs	s15, s15, s14
  3d9404:	eef57ac0 	fcmpezs	s15
  3d9408:	eef1fa10 	fmstat
  3d940c:	baffffe1 	blt	3d9398 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x28>
  3d9410:	eef76a00 	fconsts	s13, #112
  3d9414:	eef47ae6 	fcmpes	s15, s13
  3d9418:	eef1fa10 	fmstat
  3d941c:	8affffdd 	bhi	3d9398 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x28>
  3d9420:	eec57a07 	fdivs	s15, s10, s14
  3d9424:	eef57ac0 	fcmpezs	s15
  3d9428:	eef1fa10 	fmstat
  3d942c:	baffffd9 	blt	3d9398 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x28>
  3d9430:	eef47ae6 	fcmpes	s15, s13
  3d9434:	eef1fa10 	fmstat
  3d9438:	83a00000 	movhi	r0, #0	; 0x0
  3d943c:	93a00001 	movls	r0, #1	; 0x1
  3d9440:	e12fff1e 	bx	lr
  3d9444:	edd25a01 	flds	s11, [r2, #4]
  3d9448:	ed935a01 	flds	s10, [r3, #4]
  3d944c:	eef45a45 	fcmps	s11, s10
  3d9450:	eef1fa10 	fmstat
  3d9454:	1affffd8 	bne	3d93bc <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x4c>
  3d9458:	e3a00000 	mov	r0, #0	; 0x0
  3d945c:	e12fff1e 	bx	lr
  3d9460:	eef57a40 	fcmpzs	s15
  3d9464:	eef1fa10 	fmstat
  3d9468:	1affffca 	bne	3d9398 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_+0x28>
  3d946c:	eeb55a40 	fcmpzs	s10
  3d9470:	eef1fa10 	fmstat
  3d9474:	13a00000 	movne	r0, #0	; 0x0
  3d9478:	03a00001 	moveq	r0, #1	; 0x1
  3d947c:	e12fff1e 	bx	lr
