/* _ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Circle2D const&, CollisionHelpers::Segment2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19487
 * Address: 0x003c9444  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19487
 * Status: analysis listing
 */

003c9444 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2>:
  3c9444:	e92d4070 	push	{r4, r5, r6, lr}
  3c9448:	e24dd008 	sub	sp, sp, #8	; 0x8
  3c944c:	e1a04000 	mov	r4, r0
  3c9450:	e1a0600d 	mov	r6, sp
  3c9454:	e1a05003 	mov	r5, r3
  3c9458:	e1a0000d 	mov	r0, sp
  3c945c:	e1a03002 	mov	r3, r2
  3c9460:	e2842004 	add	r2, r4, #4	; 0x4
  3c9464:	ebffff30 	bl	3c912c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  3c9468:	e8960003 	ldm	r6, {r0, r1}
  3c946c:	e8850003 	stm	r5, {r0, r1}
  3c9470:	ed957a01 	flds	s14, [r5, #4]
  3c9474:	edd47a02 	flds	s15, [r4, #8]
  3c9478:	ee777a67 	fsubs	s15, s14, s15
  3c947c:	ed956a00 	flds	s12, [r5]
  3c9480:	edd46a01 	flds	s13, [r4, #4]
  3c9484:	ed947a03 	flds	s14, [r4, #12]
  3c9488:	ee677aa7 	fmuls	s15, s15, s15
  3c948c:	ee766a66 	fsubs	s13, s12, s13
  3c9490:	ee467aa6 	fmacs	s15, s13, s13
  3c9494:	ee277a07 	fmuls	s14, s14, s14
  3c9498:	eeb47ae7 	fcmpes	s14, s15
  3c949c:	eef1fa10 	fmstat
  3c94a0:	d3a00000 	movle	r0, #0	; 0x0
  3c94a4:	c3a00001 	movgt	r0, #1	; 0x1
  3c94a8:	e28dd008 	add	sp, sp, #8	; 0x8
  3c94ac:	e8bd8070 	pop	{r4, r5, r6, pc}
