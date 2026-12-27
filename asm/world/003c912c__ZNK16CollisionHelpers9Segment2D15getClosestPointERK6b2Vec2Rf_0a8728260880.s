/* _ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf
 * CollisionHelpers::Segment2D::getClosestPoint(b2Vec2 const&, float&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3749
 * Address: 0x003c912c  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3749
 * Status: analysis listing
 */

003c912c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>:
  3c912c:	ed917a02 	flds	s14, [r1, #8]
  3c9130:	ed916a04 	flds	s12, [r1, #16]
  3c9134:	ee366a47 	fsubs	s12, s12, s14
  3c9138:	edd15a01 	flds	s11, [r1, #4]
  3c913c:	edd16a03 	flds	s13, [r1, #12]
  3c9140:	edd24a01 	flds	s9, [r2, #4]
  3c9144:	ed925a00 	flds	s10, [r2]
  3c9148:	ed9f4a2d 	flds	s8, [pc, #180]
  3c914c:	e1a02000 	mov	r2, r0
  3c9150:	ee667a06 	fmuls	s15, s12, s12
  3c9154:	ee766ae5 	fsubs	s13, s13, s11
  3c9158:	ee467aa6 	fmacs	s15, s13, s13
  3c915c:	ee347ac7 	fsubs	s14, s9, s14
  3c9160:	ee267a07 	fmuls	s14, s12, s14
  3c9164:	ee755a65 	fsubs	s11, s10, s11
  3c9168:	eef47ac4 	fcmpes	s15, s8
  3c916c:	ee067aa5 	fmacs	s14, s13, s11
  3c9170:	eef1fa10 	fmstat
  3c9174:	da00000f 	ble	3c91b8 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0x8c>
  3c9178:	eeb47ac4 	fcmpes	s14, s8
  3c917c:	eef1fa10 	fmstat
  3c9180:	4a000019 	bmi	3c91ec <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xc0>
  3c9184:	eef47ac7 	fcmpes	s15, s14
  3c9188:	eef1fa10 	fmstat
  3c918c:	4a00000f 	bmi	3c91d0 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xa4>
  3c9190:	eec75a27 	fdivs	s11, s14, s15
  3c9194:	e1a00002 	mov	r0, r2
  3c9198:	edc35a00 	fsts	s11, [r3]
  3c919c:	ed917a02 	flds	s14, [r1, #8]
  3c91a0:	edd17a01 	flds	s15, [r1, #4]
  3c91a4:	ee057a86 	fmacs	s14, s11, s12
  3c91a8:	ee457aa6 	fmacs	s15, s11, s13
  3c91ac:	ed827a01 	fsts	s14, [r2, #4]
  3c91b0:	edc27a00 	fsts	s15, [r2]
  3c91b4:	e12fff1e 	bx	lr
  3c91b8:	eeb57ac0 	fcmpezs	s14
  3c91bc:	eef1fa10 	fmstat
  3c91c0:	ca000009 	bgt	3c91ec <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0xc0>
  3c91c4:	eef47ac7 	fcmpes	s15, s14
  3c91c8:	eef1fa10 	fmstat
  3c91cc:	daffffef 	ble	3c9190 <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf+0x64>
  3c91d0:	eef77a00 	fconsts	s15, #112
  3c91d4:	e281100c 	add	r1, r1, #12	; 0xc
  3c91d8:	edc37a00 	fsts	s15, [r3]
  3c91dc:	e8910003 	ldm	r1, {r0, r1}
  3c91e0:	e8820003 	stm	r2, {r0, r1}
  3c91e4:	e1a00002 	mov	r0, r2
  3c91e8:	e12fff1e 	bx	lr
  3c91ec:	e2811004 	add	r1, r1, #4	; 0x4
  3c91f0:	ed834a00 	fsts	s8, [r3]
  3c91f4:	e8910003 	ldm	r1, {r0, r1}
  3c91f8:	e8820003 	stm	r2, {r0, r1}
  3c91fc:	e1a00002 	mov	r0, r2
  3c9200:	e12fff1e 	bx	lr
  3c9204:	00000000 	.word	0x00000000
