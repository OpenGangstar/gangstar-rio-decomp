/* _ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2
 * CollisionHelpers::intersect(CollisionHelpers::Capsule2D const&, CollisionHelpers::Capsule2D const&, float&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30789
 * Address: 0x003c9544  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30789
 * Status: analysis listing
 */

003c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>:
  3c9544:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c9548:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3c954c:	eebf9a00 	fconsts	s18, #240
  3c9550:	eddf8a88 	flds	s17, [pc, #544]
  3c9554:	e24dd064 	sub	sp, sp, #100	; 0x64
  3c9558:	e1a04001 	mov	r4, r1
  3c955c:	e1a05000 	mov	r5, r0
  3c9560:	e59fc214 	ldr	ip, [pc, #532]	; 3c977c <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x238>
  3c9564:	e59d1098 	ldr	r1, [sp, #152]
  3c9568:	e2800004 	add	r0, r0, #4	; 0x4
  3c956c:	e285b00c 	add	fp, r5, #12	; 0xc
  3c9570:	e58d0014 	str	r0, [sp, #20]
  3c9574:	e58db018 	str	fp, [sp, #24]
  3c9578:	e28d002c 	add	r0, sp, #44	; 0x2c
  3c957c:	e58d1000 	str	r1, [sp]
  3c9580:	e284b00c 	add	fp, r4, #12	; 0xc
  3c9584:	e58d000c 	str	r0, [sp, #12]
  3c9588:	e28d0034 	add	r0, sp, #52	; 0x34
  3c958c:	e58db010 	str	fp, [sp, #16]
  3c9590:	e28db028 	add	fp, sp, #40	; 0x28
  3c9594:	e58d001c 	str	r0, [sp, #28]
  3c9598:	e08fc00c 	add	ip, pc, ip
  3c959c:	e58db020 	str	fp, [sp, #32]
  3c95a0:	ed839a00 	fsts	s18, [r3]
  3c95a4:	edc18a01 	fsts	s17, [r1, #4]
  3c95a8:	edc18a00 	fsts	s17, [r1]
  3c95ac:	e59db014 	ldr	fp, [sp, #20]
  3c95b0:	e28da040 	add	sl, sp, #64	; 0x40
  3c95b4:	e59fe1c4 	ldr	lr, [pc, #452]	; 3c9780 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0x23c>
  3c95b8:	edd59a05 	flds	s19, [r5, #20]
  3c95bc:	ed948a05 	flds	s16, [r4, #20]
  3c95c0:	e28d9048 	add	r9, sp, #72	; 0x48
  3c95c4:	e89b0003 	ldm	fp, {r0, r1}
  3c95c8:	e2846004 	add	r6, r4, #4	; 0x4
  3c95cc:	e79ce00e 	ldr	lr, [ip, lr]
  3c95d0:	e28d703c 	add	r7, sp, #60	; 0x3c
  3c95d4:	e59dc018 	ldr	ip, [sp, #24]
  3c95d8:	e1a08003 	mov	r8, r3
  3c95dc:	e88a0003 	stm	sl, {r0, r1}
  3c95e0:	e28ee008 	add	lr, lr, #8	; 0x8
  3c95e4:	e1a0b002 	mov	fp, r2
  3c95e8:	e89c0003 	ldm	ip, {r0, r1}
  3c95ec:	e58de028 	str	lr, [sp, #40]
  3c95f0:	e58de03c 	str	lr, [sp, #60]
  3c95f4:	e8890003 	stm	r9, {r0, r1}
  3c95f8:	e59dc00c 	ldr	ip, [sp, #12]
  3c95fc:	e8960003 	ldm	r6, {r0, r1}
  3c9600:	e88c0003 	stm	ip, {r0, r1}
  3c9604:	e59dc010 	ldr	ip, [sp, #16]
  3c9608:	e89c0003 	ldm	ip, {r0, r1}
  3c960c:	e59dc01c 	ldr	ip, [sp, #28]
  3c9610:	e88c0003 	stm	ip, {r0, r1}
  3c9614:	e1a00007 	mov	r0, r7
  3c9618:	e59d1020 	ldr	r1, [sp, #32]
  3c961c:	ebffff07 	bl	3c9240 <_ZN16CollisionHelpers9intersectERKNS_9Segment2DES2_RfS3_R6b2Vec2>
  3c9620:	e250a000 	subs	sl, r0, #0	; 0x0
  3c9624:	0a000003 	beq	3c9638 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0xf4>
  3c9628:	e3a00001 	mov	r0, #1	; 0x1
  3c962c:	e28dd064 	add	sp, sp, #100	; 0x64
  3c9630:	ecbd8b04 	vldmia	sp!, {d8-d9}
  3c9634:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c9638:	e28d9058 	add	r9, sp, #88	; 0x58
  3c963c:	e1a02006 	mov	r2, r6
  3c9640:	e1a00009 	mov	r0, r9
  3c9644:	e1a01007 	mov	r1, r7
  3c9648:	e1a0300b 	mov	r3, fp
  3c964c:	ee398a88 	fadds	s16, s19, s16
  3c9650:	ebfffeb5 	bl	3c912c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  3c9654:	eddd6a17 	flds	s13, [sp, #92]
  3c9658:	edd47a02 	flds	s15, [r4, #8]
  3c965c:	ed947a01 	flds	s14, [r4, #4]
  3c9660:	ee767ae7 	fsubs	s15, s13, s15
  3c9664:	eddd6a16 	flds	s13, [sp, #88]
  3c9668:	ee677aa7 	fmuls	s15, s15, s15
  3c966c:	ee367ac7 	fsubs	s14, s13, s14
  3c9670:	ee477a07 	fmacs	s15, s14, s14
  3c9674:	ee288a08 	fmuls	s16, s16, s16
  3c9678:	eeb48ae7 	fcmpes	s16, s15
  3c967c:	eef1fa10 	fmstat
  3c9680:	cdc88a00 	fstsgt	s17, [r8]
  3c9684:	caffffe7 	bgt	3c9628 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0xe4>
  3c9688:	e28d6050 	add	r6, sp, #80	; 0x50
  3c968c:	e1a01007 	mov	r1, r7
  3c9690:	e1a00006 	mov	r0, r6
  3c9694:	e59d2010 	ldr	r2, [sp, #16]
  3c9698:	e1a0300b 	mov	r3, fp
  3c969c:	ebfffea2 	bl	3c912c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  3c96a0:	eddd6a15 	flds	s13, [sp, #84]
  3c96a4:	edd47a04 	flds	s15, [r4, #16]
  3c96a8:	ee767ae7 	fsubs	s15, s13, s15
  3c96ac:	ed947a03 	flds	s14, [r4, #12]
  3c96b0:	eddd6a14 	flds	s13, [sp, #80]
  3c96b4:	ee677aa7 	fmuls	s15, s15, s15
  3c96b8:	ee367ac7 	fsubs	s14, s13, s14
  3c96bc:	ee477a07 	fmacs	s15, s14, s14
  3c96c0:	eeb48ae7 	fcmpes	s16, s15
  3c96c4:	eef1fa10 	fmstat
  3c96c8:	cef77a00 	fconstsgt	s15, #112
  3c96cc:	c3a00001 	movgt	r0, #1	; 0x1
  3c96d0:	cdc87a00 	fstsgt	s15, [r8]
  3c96d4:	caffffd4 	bgt	3c962c <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0xe8>
  3c96d8:	e1a00009 	mov	r0, r9
  3c96dc:	e59d2014 	ldr	r2, [sp, #20]
  3c96e0:	e59d1020 	ldr	r1, [sp, #32]
  3c96e4:	e1a03008 	mov	r3, r8
  3c96e8:	ebfffe8f 	bl	3c912c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  3c96ec:	eddd6a17 	flds	s13, [sp, #92]
  3c96f0:	edd57a02 	flds	s15, [r5, #8]
  3c96f4:	ee767ae7 	fsubs	s15, s13, s15
  3c96f8:	ed957a01 	flds	s14, [r5, #4]
  3c96fc:	eddd6a16 	flds	s13, [sp, #88]
  3c9700:	ee677aa7 	fmuls	s15, s15, s15
  3c9704:	ee367ac7 	fsubs	s14, s13, s14
  3c9708:	ee477a07 	fmacs	s15, s14, s14
  3c970c:	eeb48ae7 	fcmpes	s16, s15
  3c9710:	eef1fa10 	fmstat
  3c9714:	cdcb8a00 	fstsgt	s17, [fp]
  3c9718:	c3a00001 	movgt	r0, #1	; 0x1
  3c971c:	caffffc2 	bgt	3c962c <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0xe8>
  3c9720:	e1a00006 	mov	r0, r6
  3c9724:	e59d1020 	ldr	r1, [sp, #32]
  3c9728:	e59d2018 	ldr	r2, [sp, #24]
  3c972c:	e1a03008 	mov	r3, r8
  3c9730:	ebfffe7d 	bl	3c912c <_ZNK16CollisionHelpers9Segment2D15getClosestPointERK6b2Vec2Rf>
  3c9734:	eddd6a15 	flds	s13, [sp, #84]
  3c9738:	edd57a04 	flds	s15, [r5, #16]
  3c973c:	ee767ae7 	fsubs	s15, s13, s15
  3c9740:	ed957a03 	flds	s14, [r5, #12]
  3c9744:	eddd6a14 	flds	s13, [sp, #80]
  3c9748:	ee677aa7 	fmuls	s15, s15, s15
  3c974c:	ee367ac7 	fsubs	s14, s13, s14
  3c9750:	ee477a07 	fmacs	s15, s14, s14
  3c9754:	eeb48ae7 	fcmpes	s16, s15
  3c9758:	eef1fa10 	fmstat
  3c975c:	cef77a00 	fconstsgt	s15, #112
  3c9760:	dd889a00 	fstsle	s18, [r8]
  3c9764:	c3a00001 	movgt	r0, #1	; 0x1
  3c9768:	d1a0000a 	movle	r0, sl
  3c976c:	dd8b9a00 	fstsle	s18, [fp]
  3c9770:	cdcb7a00 	fstsgt	s15, [fp]
  3c9774:	eaffffac 	b	3c962c <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2+0xe8>
  3c9778:	00000000 	.word	0x00000000
  3c977c:	00abbf0c 	.word	0x00abbf0c
  3c9780:	00001574 	.word	0x00001574
