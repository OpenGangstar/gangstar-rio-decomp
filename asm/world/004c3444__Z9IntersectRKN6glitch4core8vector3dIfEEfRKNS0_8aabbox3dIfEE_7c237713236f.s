/* _Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE
 * Intersect(glitch::core::vector3d<float> const&, float, glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21311
 * Address: 0x004c3444  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Intersect
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21311
 * Status: analysis listing
 */

004c3444 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE>:
  4c3444:	edd27a00 	flds	s15, [r2]
  4c3448:	edd25a03 	flds	s11, [r2, #12]
  4c344c:	eef47ae5 	fcmpes	s15, s11
  4c3450:	ed926a04 	flds	s12, [r2, #16]
  4c3454:	edd26a01 	flds	s13, [r2, #4]
  4c3458:	ed907a00 	flds	s14, [r0]
  4c345c:	ee051a10 	fmsr	s10, r1
  4c3460:	eef1fa10 	fmstat
  4c3464:	eef46ac6 	fcmpes	s13, s12
  4c3468:	5ef04a67 	fcpyspl	s9, s15
  4c346c:	4ef04a65 	fcpysmi	s9, s11
  4c3470:	cef07a65 	fcpysgt	s15, s11
  4c3474:	eef1fa10 	fmstat
  4c3478:	eeb47ae4 	fcmpes	s14, s9
  4c347c:	5eb04a66 	fcpyspl	s8, s13
  4c3480:	4eb04a46 	fcpysmi	s8, s12
  4c3484:	cef06a46 	fcpysgt	s13, s12
  4c3488:	eef1fa10 	fmstat
  4c348c:	ca000003 	bgt	4c34a0 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x5c>
  4c3490:	eeb47ae7 	fcmpes	s14, s15
  4c3494:	eef1fa10 	fmstat
  4c3498:	5ef04a47 	fcpyspl	s9, s14
  4c349c:	4ef04a67 	fcpysmi	s9, s15
  4c34a0:	edd07a01 	flds	s15, [r0, #4]
  4c34a4:	eef47ac4 	fcmpes	s15, s8
  4c34a8:	eef1fa10 	fmstat
  4c34ac:	ca000003 	bgt	4c34c0 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x7c>
  4c34b0:	eef47ae6 	fcmpes	s15, s13
  4c34b4:	eef1fa10 	fmstat
  4c34b8:	5eb04a67 	fcpyspl	s8, s15
  4c34bc:	4eb04a66 	fcpysmi	s8, s13
  4c34c0:	ee777ac4 	fsubs	s15, s15, s8
  4c34c4:	ee677aa7 	fmuls	s15, s15, s15
  4c34c8:	ee377a64 	fsubs	s14, s14, s9
  4c34cc:	ee477a07 	fmacs	s15, s14, s14
  4c34d0:	ee257a05 	fmuls	s14, s10, s10
  4c34d4:	eeb47ae7 	fcmpes	s14, s15
  4c34d8:	eef1fa10 	fmstat
  4c34dc:	d3a00000 	movle	r0, #0	; 0x0
  4c34e0:	c3a00001 	movgt	r0, #1	; 0x1
  4c34e4:	e12fff1e 	bx	lr
