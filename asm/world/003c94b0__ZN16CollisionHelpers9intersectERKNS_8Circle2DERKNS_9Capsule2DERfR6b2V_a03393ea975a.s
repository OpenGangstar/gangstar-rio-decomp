/* _ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Circle2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23200
 * Address: 0x003c94b0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23200
 * Status: analysis listing
 */

003c94b0 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>:
  3c94b0:	e1a0c001 	mov	ip, r1
  3c94b4:	e2801004 	add	r1, r0, #4	; 0x4
  3c94b8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3c94bc:	ed9c7a05 	flds	s14, [ip, #20]
  3c94c0:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3c94c4:	edd07a03 	flds	s15, [r0, #12]
  3c94c8:	e8910003 	ldm	r1, {r0, r1}
  3c94cc:	ee777a27 	fadds	s15, s14, s15
  3c94d0:	e28d401c 	add	r4, sp, #28	; 0x1c
  3c94d4:	e28ce004 	add	lr, ip, #4	; 0x4
  3c94d8:	e28c600c 	add	r6, ip, #12	; 0xc
  3c94dc:	e28d7008 	add	r7, sp, #8	; 0x8
  3c94e0:	e8840003 	stm	r4, {r0, r1}
  3c94e4:	e28d5010 	add	r5, sp, #16	; 0x10
  3c94e8:	e89e0003 	ldm	lr, {r0, r1}
  3c94ec:	e59fc044 	ldr	ip, [pc, #68]	; 3c9538 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x88>
  3c94f0:	e59f4044 	ldr	r4, [pc, #68]	; 3c953c <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x8c>
  3c94f4:	e59fe044 	ldr	lr, [pc, #68]	; 3c9540 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x90>
  3c94f8:	e08fc00c 	add	ip, pc, ip
  3c94fc:	e8870003 	stm	r7, {r0, r1}
  3c9500:	e8960003 	ldm	r6, {r0, r1}
  3c9504:	e79ce00e 	ldr	lr, [ip, lr]
  3c9508:	edcd7a09 	fsts	s15, [sp, #36]
  3c950c:	e79c4004 	ldr	r4, [ip, r4]
  3c9510:	e8850003 	stm	r5, {r0, r1}
  3c9514:	e28d0018 	add	r0, sp, #24	; 0x18
  3c9518:	e28d1004 	add	r1, sp, #4	; 0x4
  3c951c:	e2844008 	add	r4, r4, #8	; 0x8
  3c9520:	e28ee008 	add	lr, lr, #8	; 0x8
  3c9524:	e58d4018 	str	r4, [sp, #24]
  3c9528:	e58de004 	str	lr, [sp, #4]
  3c952c:	ebffffc4 	bl	3c9444 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2>
  3c9530:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3c9534:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3c9538:	00abbfac 	.word	0x00abbfac
  3c953c:	0000241c 	.word	0x0000241c
  3c9540:	00001574 	.word	0x00001574
