/* _ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2
 * CollisionHelpers::canGoToPoint(CollisionHelpers::Circle2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9
 * Address: 0x003c9784  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9
 * Status: analysis listing
 */

003c9784 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>:
  3c9784:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3c9788:	ed2d8b02 	vstmdb	sp!, {d8}
  3c978c:	edd07a03 	flds	s15, [r0, #12]
  3c9790:	ed918a05 	flds	s16, [r1, #20]
  3c9794:	ee388a27 	fadds	s16, s16, s15
  3c9798:	e1a04001 	mov	r4, r1
  3c979c:	e2811004 	add	r1, r1, #4	; 0x4
  3c97a0:	e24dd038 	sub	sp, sp, #56	; 0x38
  3c97a4:	e1a09000 	mov	r9, r0
  3c97a8:	eddf7a41 	flds	s15, [pc, #260]
  3c97ac:	e8910003 	ldm	r1, {r0, r1}
  3c97b0:	e28de008 	add	lr, sp, #8	; 0x8
  3c97b4:	e284500c 	add	r5, r4, #12	; 0xc
  3c97b8:	e28d8010 	add	r8, sp, #16	; 0x10
  3c97bc:	e2899004 	add	r9, r9, #4	; 0x4
  3c97c0:	e59fc0f0 	ldr	ip, [pc, #240]	; 3c98b8 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x134>
  3c97c4:	e88e0003 	stm	lr, {r0, r1}
  3c97c8:	e28da01c 	add	sl, sp, #28	; 0x1c
  3c97cc:	e8950003 	ldm	r5, {r0, r1}
  3c97d0:	e08fc00c 	add	ip, pc, ip
  3c97d4:	e59f70e0 	ldr	r7, [pc, #224]	; 3c98bc <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x138>
  3c97d8:	e1a06003 	mov	r6, r3
  3c97dc:	e59fe0dc 	ldr	lr, [pc, #220]	; 3c98c0 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0x13c>
  3c97e0:	e28d3030 	add	r3, sp, #48	; 0x30
  3c97e4:	ee388a27 	fadds	s16, s16, s15
  3c97e8:	e8880003 	stm	r8, {r0, r1}
  3c97ec:	e8990003 	ldm	r9, {r0, r1}
  3c97f0:	e1a08002 	mov	r8, r2
  3c97f4:	e79c7007 	ldr	r7, [ip, r7]
  3c97f8:	e79ce00e 	ldr	lr, [ip, lr]
  3c97fc:	e88a0003 	stm	sl, {r0, r1}
  3c9800:	e28d0018 	add	r0, sp, #24	; 0x18
  3c9804:	e28d1004 	add	r1, sp, #4	; 0x4
  3c9808:	e28ee008 	add	lr, lr, #8	; 0x8
  3c980c:	e2877008 	add	r7, r7, #8	; 0x8
  3c9810:	e58de018 	str	lr, [sp, #24]
  3c9814:	e58d7004 	str	r7, [sp, #4]
  3c9818:	ed8d8a09 	fsts	s16, [sp, #36]
  3c981c:	ebffff08 	bl	3c9444 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Segment2DERfR6b2Vec2>
  3c9820:	e3500000 	cmp	r0, #0	; 0x0
  3c9824:	1a000008 	bne	3c984c <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0xc8>
  3c9828:	eef77a00 	fconsts	s15, #112
  3c982c:	e3a03001 	mov	r3, #1	; 0x1
  3c9830:	edc87a00 	fsts	s15, [r8]
  3c9834:	e8950003 	ldm	r5, {r0, r1}
  3c9838:	e8860003 	stm	r6, {r0, r1}
  3c983c:	e1a00003 	mov	r0, r3
  3c9840:	e28dd038 	add	sp, sp, #56	; 0x38
  3c9844:	ecbd8b02 	vldmia	sp!, {d8}
  3c9848:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3c984c:	edd46a01 	flds	s13, [r4, #4]
  3c9850:	ed946a02 	flds	s12, [r4, #8]
  3c9854:	eddd7a07 	flds	s15, [sp, #28]
  3c9858:	ed9d7a08 	flds	s14, [sp, #32]
  3c985c:	ee766ae7 	fsubs	s13, s13, s15
  3c9860:	eddd5a0d 	flds	s11, [sp, #52]
  3c9864:	e28d0028 	add	r0, sp, #40	; 0x28
  3c9868:	ee366a47 	fsubs	s12, s12, s14
  3c986c:	ee357ac7 	fsubs	s14, s11, s14
  3c9870:	eddd5a0c 	flds	s11, [sp, #48]
  3c9874:	ee757ae7 	fsubs	s15, s11, s15
  3c9878:	ee377a06 	fadds	s14, s14, s12
  3c987c:	ee777aa6 	fadds	s15, s15, s13
  3c9880:	ed8d7a0b 	fsts	s14, [sp, #44]
  3c9884:	edcd7a0a 	fsts	s15, [sp, #40]
  3c9888:	ebff00a7 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  3c988c:	eddd6a0a 	flds	s13, [sp, #40]
  3c9890:	ed9d7a07 	flds	s14, [sp, #28]
  3c9894:	eddd7a08 	flds	s15, [sp, #32]
  3c9898:	ee087a26 	fmacs	s14, s16, s13
  3c989c:	eddd6a0b 	flds	s13, [sp, #44]
  3c98a0:	e3a03000 	mov	r3, #0	; 0x0
  3c98a4:	ee487a26 	fmacs	s15, s16, s13
  3c98a8:	ed867a00 	fsts	s14, [r6]
  3c98ac:	edc67a01 	fsts	s15, [r6, #4]
  3c98b0:	eaffffe1 	b	3c983c <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2+0xb8>
  3c98b4:	3dcccccd 	.word	0x3dcccccd
  3c98b8:	00abbcd4 	.word	0x00abbcd4
  3c98bc:	00001574 	.word	0x00001574
  3c98c0:	0000241c 	.word	0x0000241c
