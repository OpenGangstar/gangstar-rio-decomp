/* _ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Segment2D const&, CollisionHelpers::Segment2D const&, float&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25727
 * Address: 0x003c9240  Size: 0x204
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25727
 * Status: analysis listing
 */

003c9240 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2>:
  3c9240:	ed904a03 	flds	s8, [r0, #12]
  3c9244:	ed907a01 	flds	s14, [r0, #4]
  3c9248:	eeb44ac7 	fcmpes	s8, s14
  3c924c:	ed905a04 	flds	s10, [r0, #16]
  3c9250:	ed906a02 	flds	s12, [r0, #8]
  3c9254:	edd15a03 	flds	s11, [r1, #12]
  3c9258:	edd17a01 	flds	s15, [r1, #4]
  3c925c:	edd16a02 	flds	s13, [r1, #8]
  3c9260:	edd14a04 	flds	s9, [r1, #16]
  3c9264:	e59d1000 	ldr	r1, [sp]
  3c9268:	eef1fa10 	fmstat
  3c926c:	eeb45ac6 	fcmpes	s10, s12
  3c9270:	5eb03a47 	fcpyspl	s6, s14
  3c9274:	4eb03a44 	fcpysmi	s6, s8
  3c9278:	eef1fa10 	fmstat
  3c927c:	eeb44ac7 	fcmpes	s8, s14
  3c9280:	5ef01a46 	fcpyspl	s3, s12
  3c9284:	4ef01a45 	fcpysmi	s3, s10
  3c9288:	eef1fa10 	fmstat
  3c928c:	eeb45ac6 	fcmpes	s10, s12
  3c9290:	deb02a47 	fcpysle	s4, s14
  3c9294:	ceb02a44 	fcpysgt	s4, s8
  3c9298:	eef1fa10 	fmstat
  3c929c:	eef45ae7 	fcmpes	s11, s15
  3c92a0:	def00a46 	fcpysle	s1, s12
  3c92a4:	cef00a45 	fcpysgt	s1, s10
  3c92a8:	eef1fa10 	fmstat
  3c92ac:	eef44ae6 	fcmpes	s9, s13
  3c92b0:	5ef02a67 	fcpyspl	s5, s15
  3c92b4:	4ef02a65 	fcpysmi	s5, s11
  3c92b8:	eef1fa10 	fmstat
  3c92bc:	eef45ae7 	fcmpes	s11, s15
  3c92c0:	5eb01a66 	fcpyspl	s2, s13
  3c92c4:	4eb01a64 	fcpysmi	s2, s9
  3c92c8:	eef1fa10 	fmstat
  3c92cc:	eef44ae6 	fcmpes	s9, s13
  3c92d0:	def03a67 	fcpysle	s7, s15
  3c92d4:	cef03a65 	fcpysgt	s7, s11
  3c92d8:	eef1fa10 	fmstat
  3c92dc:	eeb43ae3 	fcmpes	s6, s7
  3c92e0:	def03a66 	fcpysle	s7, s13
  3c92e4:	cef03a64 	fcpysgt	s7, s9
  3c92e8:	eef1fa10 	fmstat
  3c92ec:	ca000051 	bgt	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c92f0:	eeb42ae2 	fcmpes	s4, s5
  3c92f4:	eef1fa10 	fmstat
  3c92f8:	4a00004e 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c92fc:	eef41ae3 	fcmpes	s3, s7
  3c9300:	eef1fa10 	fmstat
  3c9304:	ca00004b 	bgt	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9308:	eef40ac1 	fcmpes	s1, s2
  3c930c:	eef1fa10 	fmstat
  3c9310:	4a000048 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9314:	ee344a47 	fsubs	s8, s8, s14
  3c9318:	ed9f3a48 	flds	s6, [pc, #288]
  3c931c:	ee744ae6 	fsubs	s9, s9, s13
  3c9320:	ee643a24 	fmuls	s7, s8, s9
  3c9324:	ee355a46 	fsubs	s10, s10, s12
  3c9328:	ee755ae7 	fsubs	s11, s11, s15
  3c932c:	ee553a25 	fmscs	s7, s10, s11
  3c9330:	eef02ae3 	fabss	s5, s7
  3c9334:	eef42ac3 	fcmpes	s5, s6
  3c9338:	eef1fa10 	fmstat
  3c933c:	4a00003d 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9340:	ee766a66 	fsubs	s13, s12, s13
  3c9344:	ee655aa6 	fmuls	s11, s11, s13
  3c9348:	ee646a26 	fmuls	s13, s8, s13
  3c934c:	ee777a67 	fsubs	s15, s14, s15
  3c9350:	eef53ac0 	fcmpezs	s7
  3c9354:	ee545aa7 	fmscs	s11, s9, s15
  3c9358:	eef1fa10 	fmstat
  3c935c:	ee556a27 	fmscs	s13, s10, s15
  3c9360:	ca000028 	bgt	3c9408 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1c8>
  3c9364:	eef55ac0 	fcmpezs	s11
  3c9368:	eef1fa10 	fmstat
  3c936c:	ca000031 	bgt	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9370:	eef45ae3 	fcmpes	s11, s7
  3c9374:	eef1fa10 	fmstat
  3c9378:	4a00002e 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c937c:	eef56ac0 	fcmpezs	s13
  3c9380:	eef1fa10 	fmstat
  3c9384:	ca00002b 	bgt	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9388:	eef46ae3 	fcmpes	s13, s7
  3c938c:	eef1fa10 	fmstat
  3c9390:	4a000028 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9394:	eeb76a00 	fconsts	s12, #112
  3c9398:	eec67a23 	fdivs	s15, s12, s7
  3c939c:	ee267aa7 	fmuls	s14, s13, s15
  3c93a0:	ee657aa7 	fmuls	s15, s11, s15
  3c93a4:	edc27a00 	fsts	s15, [r2]
  3c93a8:	ed837a00 	fsts	s14, [r3]
  3c93ac:	edd26a00 	flds	s13, [r2]
  3c93b0:	ed907a02 	flds	s14, [r0, #8]
  3c93b4:	edd07a01 	flds	s15, [r0, #4]
  3c93b8:	ee067a85 	fmacs	s14, s13, s10
  3c93bc:	ee467a84 	fmacs	s15, s13, s8
  3c93c0:	ed817a01 	fsts	s14, [r1, #4]
  3c93c4:	edc17a00 	fsts	s15, [r1]
  3c93c8:	edd27a00 	flds	s15, [r2]
  3c93cc:	eef57ac0 	fcmpezs	s15
  3c93d0:	eef1fa10 	fmstat
  3c93d4:	4a000017 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c93d8:	eef47ac6 	fcmpes	s15, s12
  3c93dc:	eef1fa10 	fmstat
  3c93e0:	ca000014 	bgt	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c93e4:	edd37a00 	flds	s15, [r3]
  3c93e8:	eef57ac0 	fcmpezs	s15
  3c93ec:	eef1fa10 	fmstat
  3c93f0:	4a000010 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c93f4:	eef47ac6 	fcmpes	s15, s12
  3c93f8:	eef1fa10 	fmstat
  3c93fc:	c3a00000 	movgt	r0, #0	; 0x0
  3c9400:	d3a00001 	movle	r0, #1	; 0x1
  3c9404:	e12fff1e 	bx	lr
  3c9408:	eef55ac0 	fcmpezs	s11
  3c940c:	eef1fa10 	fmstat
  3c9410:	4a000008 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9414:	eef45ae3 	fcmpes	s11, s7
  3c9418:	eef1fa10 	fmstat
  3c941c:	ca000005 	bgt	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c9420:	eef56ac0 	fcmpezs	s13
  3c9424:	eef1fa10 	fmstat
  3c9428:	4a000002 	bmi	3c9438 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x1f8>
  3c942c:	eef46ae3 	fcmpes	s13, s7
  3c9430:	eef1fa10 	fmstat
  3c9434:	daffffd6 	ble	3c9394 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2+0x154>
  3c9438:	e3a00000 	mov	r0, #0	; 0x0
  3c943c:	e12fff1e 	bx	lr
  3c9440:	3c800000 	.word	0x3c800000
