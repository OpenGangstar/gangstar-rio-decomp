/* _ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture
 * AABBQueryCallback::ReportFixture(b2Fixture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32294
 * Address: 0x003d5488  Size: 0x135c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AABBQueryCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32294
 * Status: analysis listing
 */

003d5488 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture>:
  3d5488:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d548c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3d5490:	e5903004 	ldr	r3, [r0, #4]
  3d5494:	e24ddf9b 	sub	sp, sp, #620	; 0x26c
  3d5498:	e1a04000 	mov	r4, r0
  3d549c:	e1a05001 	mov	r5, r1
  3d54a0:	e3530004 	cmp	r3, #4	; 0x4
  3d54a4:	908ff103 	addls	pc, pc, r3, lsl #2
  3d54a8:	ea0000aa 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d54ac:	ea0000b1 	b	3d5778 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2f0>
  3d54b0:	ea0001bd 	b	3d5bac <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x724>
  3d54b4:	ea000129 	b	3d5960 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x4d8>
  3d54b8:	ea000238 	b	3d5da0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x918>
  3d54bc:	eaffffff 	b	3d54c0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x38>
  3d54c0:	e1d123b4 	ldrh	r2, [r1, #52]
  3d54c4:	e5913020 	ldr	r3, [r1, #32]
  3d54c8:	e3520000 	cmp	r2, #0	; 0x0
  3d54cc:	e59320a4 	ldr	r2, [r3, #164]
  3d54d0:	1a000002 	bne	3d54e0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x58>
  3d54d4:	e1d113b6 	ldrh	r1, [r1, #54]
  3d54d8:	e3510000 	cmp	r1, #0	; 0x0
  3d54dc:	0a00009d 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d54e0:	e5d5103a 	ldrb	r1, [r5, #58]
  3d54e4:	e3510000 	cmp	r1, #0	; 0x0
  3d54e8:	0a000002 	beq	3d54f8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x70>
  3d54ec:	e5921000 	ldr	r1, [r2]
  3d54f0:	e3510000 	cmp	r1, #0	; 0x0
  3d54f4:	1a000097 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d54f8:	e3520000 	cmp	r2, #0	; 0x0
  3d54fc:	0a000002 	beq	3d550c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x84>
  3d5500:	e5921000 	ldr	r1, [r2]
  3d5504:	e3510000 	cmp	r1, #0	; 0x0
  3d5508:	1a000092 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d550c:	e5922010 	ldr	r2, [r2, #16]
  3d5510:	e3520000 	cmp	r2, #0	; 0x0
  3d5514:	0a000004 	beq	3d552c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa4>
  3d5518:	e1d220f0 	ldrsh	r2, [r2]
  3d551c:	e3520001 	cmp	r2, #1	; 0x1
  3d5520:	0a00008c 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5524:	e3520002 	cmp	r2, #2	; 0x2
  3d5528:	0a00008a 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d552c:	edd47a18 	flds	s15, [r4, #96]
  3d5530:	edd45a19 	flds	s11, [r4, #100]
  3d5534:	ed946a1b 	flds	s12, [r4, #108]
  3d5538:	edd46a1c 	flds	s13, [r4, #112]
  3d553c:	ed947a1a 	flds	s14, [r4, #104]
  3d5540:	ed9f8a88 	flds	s16, [pc, #544]
  3d5544:	ee875a88 	fdivs	s10, s15, s16
  3d5548:	edd47a1d 	flds	s15, [r4, #116]
  3d554c:	e595c024 	ldr	ip, [r5, #36]
  3d5550:	e28d7058 	add	r7, sp, #88	; 0x58
  3d5554:	e28d803c 	add	r8, sp, #60	; 0x3c
  3d5558:	edd44a24 	flds	s9, [r4, #144]
  3d555c:	e1a0000c 	mov	r0, ip
  3d5560:	edcd4a15 	fsts	s9, [sp, #84]
  3d5564:	e283300c 	add	r3, r3, #12	; 0xc
  3d5568:	e1a01007 	mov	r1, r7
  3d556c:	e1a02008 	mov	r2, r8
  3d5570:	eec55a88 	fdivs	s11, s11, s16
  3d5574:	ed8d5a0f 	fsts	s10, [sp, #60]
  3d5578:	ee866a08 	fdivs	s12, s12, s16
  3d557c:	edcd5a10 	fsts	s11, [sp, #64]
  3d5580:	eec66a88 	fdivs	s13, s13, s16
  3d5584:	ed8d6a11 	fsts	s12, [sp, #68]
  3d5588:	ee877a08 	fdivs	s14, s14, s16
  3d558c:	edcd6a12 	fsts	s13, [sp, #72]
  3d5590:	eec77a88 	fdivs	s15, s15, s16
  3d5594:	ed8d7a13 	fsts	s14, [sp, #76]
  3d5598:	edcd7a14 	fsts	s15, [sp, #80]
  3d559c:	e59cc000 	ldr	ip, [ip]
  3d55a0:	e1a0e00f 	mov	lr, pc
  3d55a4:	e59cf014 	ldr	pc, [ip, #20]
  3d55a8:	e3500000 	cmp	r0, #0	; 0x0
  3d55ac:	0a000024 	beq	3d5644 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1bc>
  3d55b0:	eddd7a18 	flds	s15, [sp, #96]
  3d55b4:	ed947a24 	flds	s14, [r4, #144]
  3d55b8:	eeb47ae7 	fcmpes	s14, s15
  3d55bc:	eef1fa10 	fmstat
  3d55c0:	da00001f 	ble	3d5644 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1bc>
  3d55c4:	eef57ac0 	fcmpezs	s15
  3d55c8:	eef1fa10 	fmstat
  3d55cc:	ba00001c 	blt	3d5644 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1bc>
  3d55d0:	eddd6a0f 	flds	s13, [sp, #60]
  3d55d4:	ed9d7a10 	flds	s14, [sp, #64]
  3d55d8:	ed9d6a12 	flds	s12, [sp, #72]
  3d55dc:	eddd5a11 	flds	s11, [sp, #68]
  3d55e0:	ee366a47 	fsubs	s12, s12, s14
  3d55e4:	e5951020 	ldr	r1, [r5, #32]
  3d55e8:	e5952024 	ldr	r2, [r5, #36]
  3d55ec:	e28d0e25 	add	r0, sp, #592	; 0x250
  3d55f0:	e28d3f96 	add	r3, sp, #600	; 0x258
  3d55f4:	ee755ae6 	fsubs	s11, s11, s13
  3d55f8:	ee077a86 	fmacs	s14, s15, s12
  3d55fc:	ee476aa5 	fmacs	s13, s15, s11
  3d5600:	ed8d7a97 	fsts	s14, [sp, #604]
  3d5604:	edcd6a96 	fsts	s13, [sp, #600]
  3d5608:	eb165329 	bl	96a2b4 <_ZNK6b2Body17GetZSpanFromPointEP7b2ShapeRK6b2Vec2>
  3d560c:	edd47a1a 	flds	s15, [r4, #104]
  3d5610:	ed947a1d 	flds	s14, [r4, #116]
  3d5614:	ee377a67 	fsubs	s14, s14, s15
  3d5618:	eddd6a18 	flds	s13, [sp, #96]
  3d561c:	ee477a26 	fmacs	s15, s14, s13
  3d5620:	ed9d7a94 	flds	s14, [sp, #592]
  3d5624:	eec77a88 	fdivs	s15, s15, s16
  3d5628:	eeb47ae7 	fcmpes	s14, s15
  3d562c:	eef1fa10 	fmstat
  3d5630:	8a000003 	bhi	3d5644 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1bc>
  3d5634:	ed9d7a95 	flds	s14, [sp, #596]
  3d5638:	eeb47ae7 	fcmpes	s14, s15
  3d563c:	eef1fa10 	fmstat
  3d5640:	adc46a24 	fstsge	s13, [r4, #144]
  3d5644:	edd47a1e 	flds	s15, [r4, #120]
  3d5648:	edd45a1f 	flds	s11, [r4, #124]
  3d564c:	ed946a21 	flds	s12, [r4, #132]
  3d5650:	edd46a22 	flds	s13, [r4, #136]
  3d5654:	ed947a20 	flds	s14, [r4, #128]
  3d5658:	ed9f8a42 	flds	s16, [pc, #264]
  3d565c:	ee875a88 	fdivs	s10, s15, s16
  3d5660:	edd47a23 	flds	s15, [r4, #140]
  3d5664:	e595c024 	ldr	ip, [r5, #36]
  3d5668:	edd44a25 	flds	s9, [r4, #148]
  3d566c:	e5953020 	ldr	r3, [r5, #32]
  3d5670:	e1a01007 	mov	r1, r7
  3d5674:	e1a0000c 	mov	r0, ip
  3d5678:	edcd4a15 	fsts	s9, [sp, #84]
  3d567c:	e1a02008 	mov	r2, r8
  3d5680:	e283300c 	add	r3, r3, #12	; 0xc
  3d5684:	eec55a88 	fdivs	s11, s11, s16
  3d5688:	ed8d5a0f 	fsts	s10, [sp, #60]
  3d568c:	ee866a08 	fdivs	s12, s12, s16
  3d5690:	edcd5a10 	fsts	s11, [sp, #64]
  3d5694:	eec66a88 	fdivs	s13, s13, s16
  3d5698:	ed8d6a11 	fsts	s12, [sp, #68]
  3d569c:	ee877a08 	fdivs	s14, s14, s16
  3d56a0:	edcd6a12 	fsts	s13, [sp, #72]
  3d56a4:	eec77a88 	fdivs	s15, s15, s16
  3d56a8:	ed8d7a13 	fsts	s14, [sp, #76]
  3d56ac:	edcd7a14 	fsts	s15, [sp, #80]
  3d56b0:	e59cc000 	ldr	ip, [ip]
  3d56b4:	e1a0e00f 	mov	lr, pc
  3d56b8:	e59cf014 	ldr	pc, [ip, #20]
  3d56bc:	e3500000 	cmp	r0, #0	; 0x0
  3d56c0:	0a000024 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d56c4:	eddd7a18 	flds	s15, [sp, #96]
  3d56c8:	ed947a25 	flds	s14, [r4, #148]
  3d56cc:	eeb47ae7 	fcmpes	s14, s15
  3d56d0:	eef1fa10 	fmstat
  3d56d4:	da00001f 	ble	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d56d8:	eef57ac0 	fcmpezs	s15
  3d56dc:	eef1fa10 	fmstat
  3d56e0:	ba00001c 	blt	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d56e4:	eddd6a0f 	flds	s13, [sp, #60]
  3d56e8:	ed9d7a10 	flds	s14, [sp, #64]
  3d56ec:	ed9d6a12 	flds	s12, [sp, #72]
  3d56f0:	eddd5a11 	flds	s11, [sp, #68]
  3d56f4:	ee366a47 	fsubs	s12, s12, s14
  3d56f8:	e5952024 	ldr	r2, [r5, #36]
  3d56fc:	e5951020 	ldr	r1, [r5, #32]
  3d5700:	e28d0e25 	add	r0, sp, #592	; 0x250
  3d5704:	e28d3f92 	add	r3, sp, #584	; 0x248
  3d5708:	ee755ae6 	fsubs	s11, s11, s13
  3d570c:	ee077a86 	fmacs	s14, s15, s12
  3d5710:	ee476aa5 	fmacs	s13, s15, s11
  3d5714:	ed8d7a93 	fsts	s14, [sp, #588]
  3d5718:	edcd6a92 	fsts	s13, [sp, #584]
  3d571c:	eb1652e4 	bl	96a2b4 <_ZNK6b2Body17GetZSpanFromPointEP7b2ShapeRK6b2Vec2>
  3d5720:	edd47a20 	flds	s15, [r4, #128]
  3d5724:	ed947a23 	flds	s14, [r4, #140]
  3d5728:	ee377a67 	fsubs	s14, s14, s15
  3d572c:	eddd6a18 	flds	s13, [sp, #96]
  3d5730:	ee477a26 	fmacs	s15, s14, s13
  3d5734:	ee877a88 	fdivs	s14, s15, s16
  3d5738:	eddd7a94 	flds	s15, [sp, #592]
  3d573c:	eef47ac7 	fcmpes	s15, s14
  3d5740:	eef1fa10 	fmstat
  3d5744:	8a000003 	bhi	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5748:	eddd7a95 	flds	s15, [sp, #596]
  3d574c:	eef47ac7 	fcmpes	s15, s14
  3d5750:	eef1fa10 	fmstat
  3d5754:	adc46a25 	fstsge	s13, [r4, #148]
  3d5758:	e3a00001 	mov	r0, #1	; 0x1
  3d575c:	e28ddf9b 	add	sp, sp, #620	; 0x26c
  3d5760:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3d5764:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d5768:	42c80000 	.word	0x42c80000
  3d576c:	3f99999a 	.word	0x3f99999a
  3d5770:	00000000 	.word	0x00000000
  3d5774:	44610000 	.word	0x44610000
  3d5778:	e5913020 	ldr	r3, [r1, #32]
  3d577c:	e59330a4 	ldr	r3, [r3, #164]
  3d5780:	e3530000 	cmp	r3, #0	; 0x0
  3d5784:	0afffff3 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5788:	e5935000 	ldr	r5, [r3]
  3d578c:	e3550000 	cmp	r5, #0	; 0x0
  3d5790:	0afffff0 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5794:	e5903008 	ldr	r3, [r0, #8]
  3d5798:	e1550003 	cmp	r5, r3
  3d579c:	0affffed 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d57a0:	e590201c 	ldr	r2, [r0, #28]
  3d57a4:	e3003145 	movw	r3, #325	; 0x145
  3d57a8:	e1520003 	cmp	r2, r3
  3d57ac:	0a0002cf 	beq	3d62f0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xe68>
  3d57b0:	e28d8f89 	add	r8, sp, #548	; 0x224
  3d57b4:	e1a01005 	mov	r1, r5
  3d57b8:	e1a00008 	mov	r0, r8
  3d57bc:	e5953000 	ldr	r3, [r5]
  3d57c0:	ed948a04 	flds	s16, [r4, #16]
  3d57c4:	e1a0e00f 	mov	lr, pc
  3d57c8:	e593f06c 	ldr	pc, [r3, #108]
  3d57cc:	e5943008 	ldr	r3, [r4, #8]
  3d57d0:	e28d7f86 	add	r7, sp, #536	; 0x218
  3d57d4:	e1a00007 	mov	r0, r7
  3d57d8:	e28d6080 	add	r6, sp, #128	; 0x80
  3d57dc:	e1a01003 	mov	r1, r3
  3d57e0:	e5933000 	ldr	r3, [r3]
  3d57e4:	e1a0e00f 	mov	lr, pc
  3d57e8:	e593f06c 	ldr	pc, [r3, #108]
  3d57ec:	e1a01008 	mov	r1, r8
  3d57f0:	e1a02007 	mov	r2, r7
  3d57f4:	e1a00006 	mov	r0, r6
  3d57f8:	eb007c1c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d57fc:	e1a00006 	mov	r0, r6
  3d5800:	eb008477 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3d5804:	edd47a04 	flds	s15, [r4, #16]
  3d5808:	eeb77a00 	fconsts	s14, #112
  3d580c:	ee050a10 	fmsr	s10, r0
  3d5810:	ee388a45 	fsubs	s16, s16, s10
  3d5814:	eec86a27 	fdivs	s13, s16, s15
  3d5818:	ed5f7a2d 	flds	s15, [pc, #-180]
  3d581c:	ee667aa7 	fmuls	s15, s13, s15
  3d5820:	eef47ac7 	fcmpes	s15, s14
  3d5824:	eef1fa10 	fmstat
  3d5828:	cef07a47 	fcpysgt	s15, s14
  3d582c:	cef08a67 	fcpysgt	s17, s15
  3d5830:	ca000004 	bgt	3d5848 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x3c0>
  3d5834:	eef57ac0 	fcmpezs	s15
  3d5838:	eef1fa10 	fmstat
  3d583c:	5a000379 	bpl	3d6628 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x11a0>
  3d5840:	ed5f8a36 	flds	s17, [pc, #-216]
  3d5844:	eef07a68 	fcpys	s15, s17
  3d5848:	e595304c 	ldr	r3, [r5, #76]
  3d584c:	ee278aa7 	fmuls	s16, s15, s15
  3d5850:	e5d32020 	ldrb	r2, [r3, #32]
  3d5854:	e3520000 	cmp	r2, #0	; 0x0
  3d5858:	1a0002f4 	bne	3d6430 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xfa8>
  3d585c:	e1c361d8 	ldrd	r6, [r3, #24]
  3d5860:	e3a00002 	mov	r0, #2	; 0x2
  3d5864:	e3a01000 	mov	r1, #0	; 0x0
  3d5868:	e0062000 	and	r2, r6, r0
  3d586c:	e0073001 	and	r3, r7, r1
  3d5870:	e1920003 	orrs	r0, r2, r3
  3d5874:	0affffb7 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5878:	edd47a05 	flds	s15, [r4, #20]
  3d587c:	eef87ae7 	fsitos	s15, s15
  3d5880:	e594101c 	ldr	r1, [r4, #28]
  3d5884:	e3a02005 	mov	r2, #5	; 0x5
  3d5888:	e595c000 	ldr	ip, [r5]
  3d588c:	e28d703c 	add	r7, sp, #60	; 0x3c
  3d5890:	e594300c 	ldr	r3, [r4, #12]
  3d5894:	e1a00005 	mov	r0, r5
  3d5898:	e58d1000 	str	r1, [sp]
  3d589c:	e28d6f71 	add	r6, sp, #452	; 0x1c4
  3d58a0:	e28d8f6e 	add	r8, sp, #440	; 0x1b8
  3d58a4:	e28dae25 	add	sl, sp, #592	; 0x250
  3d58a8:	ee677a88 	fmuls	s15, s15, s16
  3d58ac:	eefd7ae7 	ftosizs	s15, s15
  3d58b0:	ee171a90 	fmrs	r1, s15
  3d58b4:	e1a0e00f 	mov	lr, pc
  3d58b8:	e59cf0d0 	ldr	pc, [ip, #208]
  3d58bc:	e1a00007 	mov	r0, r7
  3d58c0:	e1a01005 	mov	r1, r5
  3d58c4:	e5953000 	ldr	r3, [r5]
  3d58c8:	e1a0e00f 	mov	lr, pc
  3d58cc:	e593f06c 	ldr	pc, [r3, #108]
  3d58d0:	e5943008 	ldr	r3, [r4, #8]
  3d58d4:	e1a00006 	mov	r0, r6
  3d58d8:	e1a01003 	mov	r1, r3
  3d58dc:	e5933000 	ldr	r3, [r3]
  3d58e0:	e1a0e00f 	mov	lr, pc
  3d58e4:	e593f06c 	ldr	pc, [r3, #108]
  3d58e8:	e1a01007 	mov	r1, r7
  3d58ec:	e1a02006 	mov	r2, r6
  3d58f0:	e1a00008 	mov	r0, r8
  3d58f4:	eb007bdd 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d58f8:	e1a00008 	mov	r0, r8
  3d58fc:	eb007bb5 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d5900:	e1a03000 	mov	r3, r0
  3d5904:	e1a0000a 	mov	r0, sl
  3d5908:	ed937a01 	flds	s14, [r3, #4]
  3d590c:	edd37a00 	flds	s15, [r3]
  3d5910:	ed8d7a95 	fsts	s14, [sp, #596]
  3d5914:	edcd7a94 	fsts	s15, [sp, #592]
  3d5918:	ebfed083 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  3d591c:	eef27a04 	fconsts	s15, #36
  3d5920:	ed9d7a95 	flds	s14, [sp, #596]
  3d5924:	eddd6a94 	flds	s13, [sp, #592]
  3d5928:	e1a0100a 	mov	r1, sl
  3d592c:	e1a00005 	mov	r0, r5
  3d5930:	ee687aa7 	fmuls	s15, s17, s15
  3d5934:	ee277a27 	fmuls	s14, s14, s15
  3d5938:	ee667aa7 	fmuls	s15, s13, s15
  3d593c:	ed8d7a95 	fsts	s14, [sp, #596]
  3d5940:	edcd7a94 	fsts	s15, [sp, #592]
  3d5944:	eb065f2f 	bl	56d608 <_ZN9Character16setBlastVelocityERK6b2Vec2>
  3d5948:	ed5f7a77 	flds	s15, [pc, #-476]
  3d594c:	ee285aa7 	fmuls	s10, s17, s15
  3d5950:	e1a00005 	mov	r0, r5
  3d5954:	ee151a10 	fmrs	r1, s10
  3d5958:	eb065f2e 	bl	56d618 <_ZN9Character17setBlastZVelocityEf>
  3d595c:	eaffff7d 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5960:	e5913020 	ldr	r3, [r1, #32]
  3d5964:	e59360a4 	ldr	r6, [r3, #164]
  3d5968:	e3560000 	cmp	r6, #0	; 0x0
  3d596c:	0affff79 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5970:	e5965000 	ldr	r5, [r6]
  3d5974:	e3550000 	cmp	r5, #0	; 0x0
  3d5978:	0affff76 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d597c:	e5903008 	ldr	r3, [r0, #8]
  3d5980:	e1550003 	cmp	r5, r3
  3d5984:	0affff73 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5988:	e3530000 	cmp	r3, #0	; 0x0
  3d598c:	0a00000d 	beq	3d59c8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x540>
  3d5990:	e593304c 	ldr	r3, [r3, #76]
  3d5994:	e3a00002 	mov	r0, #2	; 0x2
  3d5998:	e3a01000 	mov	r1, #0	; 0x0
  3d599c:	e1c381d8 	ldrd	r8, [r3, #24]
  3d59a0:	e0082000 	and	r2, r8, r0
  3d59a4:	e0093001 	and	r3, r9, r1
  3d59a8:	e192c003 	orrs	ip, r2, r3
  3d59ac:	0a000005 	beq	3d59c8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x540>
  3d59b0:	e595304c 	ldr	r3, [r5, #76]
  3d59b4:	e1c381d8 	ldrd	r8, [r3, #24]
  3d59b8:	e0082000 	and	r2, r8, r0
  3d59bc:	e0093001 	and	r3, r9, r1
  3d59c0:	e1920003 	orrs	r0, r2, r3
  3d59c4:	1a0001ee 	bne	3d6184 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xcfc>
  3d59c8:	e1a00005 	mov	r0, r5
  3d59cc:	ebffda08 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3d59d0:	e3500000 	cmp	r0, #0	; 0x0
  3d59d4:	0affff5f 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d59d8:	e28d8e17 	add	r8, sp, #368	; 0x170
  3d59dc:	e1a01005 	mov	r1, r5
  3d59e0:	e1a00008 	mov	r0, r8
  3d59e4:	e5953000 	ldr	r3, [r5]
  3d59e8:	e1a0e00f 	mov	lr, pc
  3d59ec:	e593f06c 	ldr	pc, [r3, #108]
  3d59f0:	e5943008 	ldr	r3, [r4, #8]
  3d59f4:	e28d7f59 	add	r7, sp, #356	; 0x164
  3d59f8:	e28d6f56 	add	r6, sp, #344	; 0x158
  3d59fc:	e1a01003 	mov	r1, r3
  3d5a00:	e1a00007 	mov	r0, r7
  3d5a04:	e5933000 	ldr	r3, [r3]
  3d5a08:	e1a0e00f 	mov	lr, pc
  3d5a0c:	e593f06c 	ldr	pc, [r3, #108]
  3d5a10:	e1a01008 	mov	r1, r8
  3d5a14:	e1a02007 	mov	r2, r7
  3d5a18:	e1a00006 	mov	r0, r6
  3d5a1c:	eb007b93 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d5a20:	e1a00006 	mov	r0, r6
  3d5a24:	eb007b6b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d5a28:	ed946a08 	flds	s12, [r4, #32]
  3d5a2c:	eeb76ac6 	fcvtds	d6, s12
  3d5a30:	ed9f7bd2 	vldr	d7, [pc, #840]	; 3d5d80 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x8f8>
  3d5a34:	ee266b07 	fmuld	d6, d6, d7
  3d5a38:	ed9f7bd2 	vldr	d7, [pc, #840]	; 3d5d88 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x900>
  3d5a3c:	ee865b07 	fdivd	d5, d6, d7
  3d5a40:	e1a06000 	mov	r6, r0
  3d5a44:	ec510b15 	vmov	r0, r1, d5
  3d5a48:	ebfe6b7f 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  3d5a4c:	ed965a01 	flds	s10, [r6, #4]
  3d5a50:	edd47a0a 	flds	s15, [r4, #40]
  3d5a54:	ee657a27 	fmuls	s15, s10, s15
  3d5a58:	ed946a09 	flds	s12, [r4, #36]
  3d5a5c:	edd65a00 	flds	s11, [r6]
  3d5a60:	edd66a02 	flds	s13, [r6, #8]
  3d5a64:	ed947a0b 	flds	s14, [r4, #44]
  3d5a68:	ee457a86 	fmacs	s15, s11, s12
  3d5a6c:	ee467a87 	fmacs	s15, s13, s14
  3d5a70:	ec410b16 	vmov	d6, r0, r1
  3d5a74:	eeb77ae7 	fcvtds	d7, s15
  3d5a78:	eeb47b46 	fcmpd	d7, d6
  3d5a7c:	eef1fa10 	fmstat
  3d5a80:	daffff34 	ble	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5a84:	e28d8f53 	add	r8, sp, #332	; 0x14c
  3d5a88:	e1a01005 	mov	r1, r5
  3d5a8c:	e1a00008 	mov	r0, r8
  3d5a90:	e5953000 	ldr	r3, [r5]
  3d5a94:	ed948a04 	flds	s16, [r4, #16]
  3d5a98:	e1a0e00f 	mov	lr, pc
  3d5a9c:	e593f06c 	ldr	pc, [r3, #108]
  3d5aa0:	e5943008 	ldr	r3, [r4, #8]
  3d5aa4:	e28d7d05 	add	r7, sp, #320	; 0x140
  3d5aa8:	e1a00007 	mov	r0, r7
  3d5aac:	e28d6068 	add	r6, sp, #104	; 0x68
  3d5ab0:	e1a01003 	mov	r1, r3
  3d5ab4:	e5933000 	ldr	r3, [r3]
  3d5ab8:	e1a0e00f 	mov	lr, pc
  3d5abc:	e593f06c 	ldr	pc, [r3, #108]
  3d5ac0:	e1a01008 	mov	r1, r8
  3d5ac4:	e1a02007 	mov	r2, r7
  3d5ac8:	e1a00006 	mov	r0, r6
  3d5acc:	eb007b67 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d5ad0:	e1a00006 	mov	r0, r6
  3d5ad4:	eb0083c2 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3d5ad8:	edd47a04 	flds	s15, [r4, #16]
  3d5adc:	eeb77a00 	fconsts	s14, #112
  3d5ae0:	ee060a90 	fmsr	s13, r0
  3d5ae4:	ee388a66 	fsubs	s16, s16, s13
  3d5ae8:	eec87a27 	fdivs	s15, s16, s15
  3d5aec:	eef47ac7 	fcmpes	s15, s14
  3d5af0:	eef1fa10 	fmstat
  3d5af4:	cef07a47 	fcpysgt	s15, s14
  3d5af8:	ca000003 	bgt	3d5b0c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x684>
  3d5afc:	eef57a40 	fcmpzs	s15
  3d5b00:	ed9f7aa4 	flds	s14, [pc, #656]
  3d5b04:	eef1fa10 	fmstat
  3d5b08:	4ef07a47 	fcpysmi	s15, s14
  3d5b0c:	ed947a05 	flds	s14, [r4, #20]
  3d5b10:	eeb87ac7 	fsitos	s14, s14
  3d5b14:	e594101c 	ldr	r1, [r4, #28]
  3d5b18:	e3a02000 	mov	r2, #0	; 0x0
  3d5b1c:	e5943008 	ldr	r3, [r4, #8]
  3d5b20:	e1a00005 	mov	r0, r5
  3d5b24:	e595c000 	ldr	ip, [r5]
  3d5b28:	e3a06002 	mov	r6, #2	; 0x2
  3d5b2c:	e58d1000 	str	r1, [sp]
  3d5b30:	e3a07000 	mov	r7, #0	; 0x0
  3d5b34:	ee677a27 	fmuls	s15, s14, s15
  3d5b38:	eefd7ae7 	ftosizs	s15, s15
  3d5b3c:	ee171a90 	fmrs	r1, s15
  3d5b40:	e1a0e00f 	mov	lr, pc
  3d5b44:	e59cf0d0 	ldr	pc, [ip, #208]
  3d5b48:	e595304c 	ldr	r3, [r5, #76]
  3d5b4c:	e1c381d8 	ldrd	r8, [r3, #24]
  3d5b50:	e0080006 	and	r0, r8, r6
  3d5b54:	e0091007 	and	r1, r9, r7
  3d5b58:	e1902001 	orrs	r2, r0, r1
  3d5b5c:	0a000005 	beq	3d5b78 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x6f0>
  3d5b60:	e5d52a64 	ldrb	r2, [r5, #2660]
  3d5b64:	e3520000 	cmp	r2, #0	; 0x0
  3d5b68:	1a000002 	bne	3d5b78 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x6f0>
  3d5b6c:	e1a00005 	mov	r0, r5
  3d5b70:	eb06a974 	bl	580148 <_ZN9Character9setOnFireEv>
  3d5b74:	e595304c 	ldr	r3, [r5, #76]
  3d5b78:	e5933010 	ldr	r3, [r3, #16]
  3d5b7c:	e3530006 	cmp	r3, #6	; 0x6
  3d5b80:	0a000005 	beq	3d5b9c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x714>
  3d5b84:	e3530004 	cmp	r3, #4	; 0x4
  3d5b88:	0a000003 	beq	3d5b9c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x714>
  3d5b8c:	e3530005 	cmp	r3, #5	; 0x5
  3d5b90:	0a000001 	beq	3d5b9c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x714>
  3d5b94:	e3530007 	cmp	r3, #7	; 0x7
  3d5b98:	1afffeee 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5b9c:	e1a00005 	mov	r0, r5
  3d5ba0:	e3a01001 	mov	r1, #1	; 0x1
  3d5ba4:	eb093987 	bl	6241c8 <_ZN7Vehicle13setFireSwitchEb>
  3d5ba8:	eafffeea 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5bac:	e5913020 	ldr	r3, [r1, #32]
  3d5bb0:	e59360a4 	ldr	r6, [r3, #164]
  3d5bb4:	e3560000 	cmp	r6, #0	; 0x0
  3d5bb8:	0afffee6 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5bbc:	e5965000 	ldr	r5, [r6]
  3d5bc0:	e3550000 	cmp	r5, #0	; 0x0
  3d5bc4:	0afffee3 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5bc8:	e5903008 	ldr	r3, [r0, #8]
  3d5bcc:	e1550003 	cmp	r5, r3
  3d5bd0:	0afffee0 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5bd4:	e3530000 	cmp	r3, #0	; 0x0
  3d5bd8:	0a00000d 	beq	3d5c14 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x78c>
  3d5bdc:	e593304c 	ldr	r3, [r3, #76]
  3d5be0:	e3a00002 	mov	r0, #2	; 0x2
  3d5be4:	e3a01000 	mov	r1, #0	; 0x0
  3d5be8:	e1c381d8 	ldrd	r8, [r3, #24]
  3d5bec:	e0082000 	and	r2, r8, r0
  3d5bf0:	e0093001 	and	r3, r9, r1
  3d5bf4:	e192c003 	orrs	ip, r2, r3
  3d5bf8:	0a000005 	beq	3d5c14 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x78c>
  3d5bfc:	e595304c 	ldr	r3, [r5, #76]
  3d5c00:	e1c381d8 	ldrd	r8, [r3, #24]
  3d5c04:	e0082000 	and	r2, r8, r0
  3d5c08:	e0093001 	and	r3, r9, r1
  3d5c0c:	e1920003 	orrs	r0, r2, r3
  3d5c10:	1a000151 	bne	3d615c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xcd4>
  3d5c14:	e28d8f6b 	add	r8, sp, #428	; 0x1ac
  3d5c18:	e1a01005 	mov	r1, r5
  3d5c1c:	e1a00008 	mov	r0, r8
  3d5c20:	e5953000 	ldr	r3, [r5]
  3d5c24:	e1a0e00f 	mov	lr, pc
  3d5c28:	e593f06c 	ldr	pc, [r3, #108]
  3d5c2c:	e5943008 	ldr	r3, [r4, #8]
  3d5c30:	e28d7e1a 	add	r7, sp, #416	; 0x1a0
  3d5c34:	e28d6f65 	add	r6, sp, #404	; 0x194
  3d5c38:	e1a01003 	mov	r1, r3
  3d5c3c:	e1a00007 	mov	r0, r7
  3d5c40:	e5933000 	ldr	r3, [r3]
  3d5c44:	e1a0e00f 	mov	lr, pc
  3d5c48:	e593f06c 	ldr	pc, [r3, #108]
  3d5c4c:	e1a01008 	mov	r1, r8
  3d5c50:	e1a02007 	mov	r2, r7
  3d5c54:	e1a00006 	mov	r0, r6
  3d5c58:	eb007b04 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d5c5c:	e1a00006 	mov	r0, r6
  3d5c60:	eb007adc 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d5c64:	ed946a08 	flds	s12, [r4, #32]
  3d5c68:	eeb76ac6 	fcvtds	d6, s12
  3d5c6c:	ed9f7b43 	vldr	d7, [pc, #268]	; 3d5d80 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x8f8>
  3d5c70:	ee266b07 	fmuld	d6, d6, d7
  3d5c74:	ed9f7b43 	vldr	d7, [pc, #268]	; 3d5d88 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x900>
  3d5c78:	ee865b07 	fdivd	d5, d6, d7
  3d5c7c:	e1a06000 	mov	r6, r0
  3d5c80:	ec510b15 	vmov	r0, r1, d5
  3d5c84:	ebfe6af0 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  3d5c88:	ed965a01 	flds	s10, [r6, #4]
  3d5c8c:	edd47a0a 	flds	s15, [r4, #40]
  3d5c90:	ee657a27 	fmuls	s15, s10, s15
  3d5c94:	ed946a09 	flds	s12, [r4, #36]
  3d5c98:	edd65a00 	flds	s11, [r6]
  3d5c9c:	edd66a02 	flds	s13, [r6, #8]
  3d5ca0:	ed947a0b 	flds	s14, [r4, #44]
  3d5ca4:	ee457a86 	fmacs	s15, s11, s12
  3d5ca8:	ee467a87 	fmacs	s15, s13, s14
  3d5cac:	ec410b16 	vmov	d6, r0, r1
  3d5cb0:	eeb77ae7 	fcvtds	d7, s15
  3d5cb4:	eeb47b46 	fcmpd	d7, d6
  3d5cb8:	eef1fa10 	fmstat
  3d5cbc:	dafffea5 	ble	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5cc0:	e28d8f62 	add	r8, sp, #392	; 0x188
  3d5cc4:	e1a01005 	mov	r1, r5
  3d5cc8:	e1a00008 	mov	r0, r8
  3d5ccc:	e5953000 	ldr	r3, [r5]
  3d5cd0:	ed948a04 	flds	s16, [r4, #16]
  3d5cd4:	e1a0e00f 	mov	lr, pc
  3d5cd8:	e593f06c 	ldr	pc, [r3, #108]
  3d5cdc:	e5943008 	ldr	r3, [r4, #8]
  3d5ce0:	e28d7f5f 	add	r7, sp, #380	; 0x17c
  3d5ce4:	e1a00007 	mov	r0, r7
  3d5ce8:	e28d6074 	add	r6, sp, #116	; 0x74
  3d5cec:	e1a01003 	mov	r1, r3
  3d5cf0:	e5933000 	ldr	r3, [r3]
  3d5cf4:	e1a0e00f 	mov	lr, pc
  3d5cf8:	e593f06c 	ldr	pc, [r3, #108]
  3d5cfc:	e1a01008 	mov	r1, r8
  3d5d00:	e1a02007 	mov	r2, r7
  3d5d04:	e1a00006 	mov	r0, r6
  3d5d08:	eb007ad8 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d5d0c:	e1a00006 	mov	r0, r6
  3d5d10:	eb008333 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3d5d14:	edd47a04 	flds	s15, [r4, #16]
  3d5d18:	eeb77a00 	fconsts	s14, #112
  3d5d1c:	ee050a10 	fmsr	s10, r0
  3d5d20:	ee388a45 	fsubs	s16, s16, s10
  3d5d24:	eec87a27 	fdivs	s15, s16, s15
  3d5d28:	eef47ac7 	fcmpes	s15, s14
  3d5d2c:	eef1fa10 	fmstat
  3d5d30:	cef07a47 	fcpysgt	s15, s14
  3d5d34:	ca000003 	bgt	3d5d48 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x8c0>
  3d5d38:	eef57a40 	fcmpzs	s15
  3d5d3c:	ed9f7a15 	flds	s14, [pc, #84]
  3d5d40:	eef1fa10 	fmstat
  3d5d44:	4ef07a47 	fcpysmi	s15, s14
  3d5d48:	ed947a05 	flds	s14, [r4, #20]
  3d5d4c:	eeb87ac7 	fsitos	s14, s14
  3d5d50:	e594101c 	ldr	r1, [r4, #28]
  3d5d54:	e1a00005 	mov	r0, r5
  3d5d58:	e5942018 	ldr	r2, [r4, #24]
  3d5d5c:	e5943008 	ldr	r3, [r4, #8]
  3d5d60:	e595c000 	ldr	ip, [r5]
  3d5d64:	e58d1000 	str	r1, [sp]
  3d5d68:	ee677a27 	fmuls	s15, s14, s15
  3d5d6c:	eefd7ae7 	ftosizs	s15, s15
  3d5d70:	ee171a90 	fmrs	r1, s15
  3d5d74:	e1a0e00f 	mov	lr, pc
  3d5d78:	e59cf0d0 	ldr	pc, [ip, #208]
  3d5d7c:	eafffe75 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5d80:	53c8d4f1 	.word	0x53c8d4f1
  3d5d84:	400921fb 	.word	0x400921fb
  3d5d88:	00000000 	.word	0x00000000
  3d5d8c:	40668000 	.word	0x40668000
  3d5d90:	00ab27a8 	.word	0x00ab27a8
  3d5d94:	42480000 	.word	0x42480000
  3d5d98:	00000000 	.word	0x00000000
  3d5d9c:	42c80000 	.word	0x42c80000
  3d5da0:	e5906008 	ldr	r6, [r0, #8]
  3d5da4:	e5917020 	ldr	r7, [r1, #32]
  3d5da8:	e1a00006 	mov	r0, r6
  3d5dac:	e5963000 	ldr	r3, [r6]
  3d5db0:	e1a0e00f 	mov	lr, pc
  3d5db4:	e593f08c 	ldr	pc, [r3, #140]
  3d5db8:	e1570000 	cmp	r7, r0
  3d5dbc:	0afffe65 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5dc0:	e5d5303a 	ldrb	r3, [r5, #58]
  3d5dc4:	e3530000 	cmp	r3, #0	; 0x0
  3d5dc8:	1afffe62 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5dcc:	e5952020 	ldr	r2, [r5, #32]
  3d5dd0:	e59270a4 	ldr	r7, [r2, #164]
  3d5dd4:	e3570000 	cmp	r7, #0	; 0x0
  3d5dd8:	0a0000d7 	beq	3d613c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xcb4>
  3d5ddc:	e5d63554 	ldrb	r3, [r6, #1364]
  3d5de0:	e3530000 	cmp	r3, #0	; 0x0
  3d5de4:	0a0000d1 	beq	3d6130 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xca8>
  3d5de8:	e5d635b0 	ldrb	r3, [r6, #1456]
  3d5dec:	e3530000 	cmp	r3, #0	; 0x0
  3d5df0:	1a000208 	bne	3d6618 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1190>
  3d5df4:	e5978000 	ldr	r8, [r7]
  3d5df8:	e3580000 	cmp	r8, #0	; 0x0
  3d5dfc:	0a000213 	beq	3d6650 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x11c8>
  3d5e00:	e5983000 	ldr	r3, [r8]
  3d5e04:	e28d0f4d 	add	r0, sp, #308	; 0x134
  3d5e08:	e1a01008 	mov	r1, r8
  3d5e0c:	e1a0e00f 	mov	lr, pc
  3d5e10:	e593f06c 	ldr	pc, [r3, #108]
  3d5e14:	ed9d8a4f 	flds	s16, [sp, #316]
  3d5e18:	e5963000 	ldr	r3, [r6]
  3d5e1c:	e28d0f4a 	add	r0, sp, #296	; 0x128
  3d5e20:	e1a01006 	mov	r1, r6
  3d5e24:	ed5f8a26 	flds	s17, [pc, #-152]
  3d5e28:	e1a0e00f 	mov	lr, pc
  3d5e2c:	e593f06c 	ldr	pc, [r3, #108]
  3d5e30:	ee787a28 	fadds	s15, s16, s17
  3d5e34:	ed9d7a4c 	flds	s14, [sp, #304]
  3d5e38:	eeb47ae7 	fcmpes	s14, s15
  3d5e3c:	eef1fa10 	fmstat
  3d5e40:	cafffe44 	bgt	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5e44:	ee388a68 	fsubs	s16, s16, s17
  3d5e48:	e5963000 	ldr	r3, [r6]
  3d5e4c:	e28d0f47 	add	r0, sp, #284	; 0x11c
  3d5e50:	e1a01006 	mov	r1, r6
  3d5e54:	e1a0e00f 	mov	lr, pc
  3d5e58:	e593f06c 	ldr	pc, [r3, #108]
  3d5e5c:	eddd7a49 	flds	s15, [sp, #292]
  3d5e60:	eef47ac8 	fcmpes	s15, s16
  3d5e64:	eef1fa10 	fmstat
  3d5e68:	4afffe3a 	bmi	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5e6c:	e5973010 	ldr	r3, [r7, #16]
  3d5e70:	e3530000 	cmp	r3, #0	; 0x0
  3d5e74:	0a000002 	beq	3d5e84 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x9fc>
  3d5e78:	e1d330f0 	ldrsh	r3, [r3]
  3d5e7c:	e3530003 	cmp	r3, #3	; 0x3
  3d5e80:	0a00000d 	beq	3d5ebc <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa34>
  3d5e84:	e3580000 	cmp	r8, #0	; 0x0
  3d5e88:	0afffe32 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5e8c:	e1a00006 	mov	r0, r6
  3d5e90:	eb06539b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d5e94:	e3500000 	cmp	r0, #0	; 0x0
  3d5e98:	0a000236 	beq	3d6778 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x12f0>
  3d5e9c:	e598304c 	ldr	r3, [r8, #76]
  3d5ea0:	e5d33020 	ldrb	r3, [r3, #32]
  3d5ea4:	e3530000 	cmp	r3, #0	; 0x0
  3d5ea8:	1a00023d 	bne	3d67a4 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x131c>
  3d5eac:	e5983008 	ldr	r3, [r8, #8]
  3d5eb0:	e7e036d3 	ubfx	r3, r3, #13, #1
  3d5eb4:	e3530000 	cmp	r3, #0	; 0x0
  3d5eb8:	0afffe26 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5ebc:	e51f3134 	ldr	r3, [pc, #-308]	; 3d5d90 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x908>
  3d5ec0:	e79f3003 	ldr	r3, [pc, r3]
  3d5ec4:	e5d33000 	ldrb	r3, [r3]
  3d5ec8:	e3530000 	cmp	r3, #0	; 0x0
  3d5ecc:	1a0001e9 	bne	3d6678 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x11f0>
  3d5ed0:	e5963000 	ldr	r3, [r6]
  3d5ed4:	e1a00006 	mov	r0, r6
  3d5ed8:	e1a0e00f 	mov	lr, pc
  3d5edc:	e593f08c 	ldr	pc, [r3, #140]
  3d5ee0:	e28d7058 	add	r7, sp, #88	; 0x58
  3d5ee4:	e3a08000 	mov	r8, #0	; 0x0
  3d5ee8:	e280000c 	add	r0, r0, #12	; 0xc
  3d5eec:	e8900003 	ldm	r0, {r0, r1}
  3d5ef0:	e8870003 	stm	r7, {r0, r1}
  3d5ef4:	e5d63554 	ldrb	r3, [r6, #1364]
  3d5ef8:	e3530000 	cmp	r3, #0	; 0x0
  3d5efc:	0a0000f9 	beq	3d62e8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xe60>
  3d5f00:	e5d635b0 	ldrb	r3, [r6, #1456]
  3d5f04:	e3530000 	cmp	r3, #0	; 0x0
  3d5f08:	1a0000f6 	bne	3d62e8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xe60>
  3d5f0c:	e2862e5a 	add	r2, r6, #1440	; 0x5a0
  3d5f10:	e28d3060 	add	r3, sp, #96	; 0x60
  3d5f14:	e2822004 	add	r2, r2, #4	; 0x4
  3d5f18:	e8920003 	ldm	r2, {r0, r1}
  3d5f1c:	e8830003 	stm	r3, {r0, r1}
  3d5f20:	e5d63554 	ldrb	r3, [r6, #1364]
  3d5f24:	e3530000 	cmp	r3, #0	; 0x0
  3d5f28:	0a0000ee 	beq	3d62e8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xe60>
  3d5f2c:	e5d635b0 	ldrb	r3, [r6, #1456]
  3d5f30:	e3530000 	cmp	r3, #0	; 0x0
  3d5f34:	03a0c001 	moveq	ip, #1	; 0x1
  3d5f38:	1a0000ea 	bne	3d62e8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xe60>
  3d5f3c:	e28dbe25 	add	fp, sp, #592	; 0x250
  3d5f40:	e1a00005 	mov	r0, r5
  3d5f44:	e28d1f99 	add	r1, sp, #612	; 0x264
  3d5f48:	e1a0200b 	mov	r2, fp
  3d5f4c:	e1a03007 	mov	r3, r7
  3d5f50:	e58dc000 	str	ip, [sp]
  3d5f54:	e58d8004 	str	r8, [sp, #4]
  3d5f58:	eb065a6c 	bl	56c910 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb>
  3d5f5c:	e3700001 	cmn	r0, #1	; 0x1
  3d5f60:	e1a09000 	mov	r9, r0
  3d5f64:	0afffdfb 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d5f68:	eddd7a99 	flds	s15, [sp, #612]
  3d5f6c:	ed9d7a19 	flds	s14, [sp, #100]
  3d5f70:	ee278a87 	fmuls	s16, s15, s14
  3d5f74:	ed9d7a18 	flds	s14, [sp, #96]
  3d5f78:	ed1f9a7a 	flds	s18, [pc, #-488]
  3d5f7c:	e28d0e11 	add	r0, sp, #272	; 0x110
  3d5f80:	ed8d9a0f 	fsts	s18, [sp, #60]
  3d5f84:	ed8d9a10 	fsts	s18, [sp, #64]
  3d5f88:	ed8d9a11 	fsts	s18, [sp, #68]
  3d5f8c:	e1a01006 	mov	r1, r6
  3d5f90:	e5963000 	ldr	r3, [r6]
  3d5f94:	ee678a87 	fmuls	s17, s15, s14
  3d5f98:	eeb77a00 	fconsts	s14, #112
  3d5f9c:	ee777a67 	fsubs	s15, s14, s15
  3d5fa0:	ed9d7a17 	flds	s14, [sp, #92]
  3d5fa4:	ee078a87 	fmacs	s16, s15, s14
  3d5fa8:	ed9d7a16 	flds	s14, [sp, #88]
  3d5fac:	ee478a87 	fmacs	s17, s15, s14
  3d5fb0:	e1a0e00f 	mov	lr, pc
  3d5fb4:	e593f06c 	ldr	pc, [r3, #108]
  3d5fb8:	ed5f7a89 	flds	s15, [pc, #-548]
  3d5fbc:	ed9d7a46 	flds	s14, [sp, #280]
  3d5fc0:	ed8d7a11 	fsts	s14, [sp, #68]
  3d5fc4:	e3580000 	cmp	r8, #0	; 0x0
  3d5fc8:	ee287a27 	fmuls	s14, s16, s15
  3d5fcc:	ee687aa7 	fmuls	s15, s17, s15
  3d5fd0:	ed8d7a10 	fsts	s14, [sp, #64]
  3d5fd4:	edcd7a0f 	fsts	s15, [sp, #60]
  3d5fd8:	1a000073 	bne	3d61ac <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xd24>
  3d5fdc:	e28d803c 	add	r8, sp, #60	; 0x3c
  3d5fe0:	e28da0bc 	add	sl, sp, #188	; 0xbc
  3d5fe4:	e5963000 	ldr	r3, [r6]
  3d5fe8:	e1a0000a 	mov	r0, sl
  3d5fec:	e1a01006 	mov	r1, r6
  3d5ff0:	e1a0e00f 	mov	lr, pc
  3d5ff4:	e593f06c 	ldr	pc, [r3, #108]
  3d5ff8:	e1a00008 	mov	r0, r8
  3d5ffc:	e1a0100a 	mov	r1, sl
  3d6000:	eb007b72 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3d6004:	edd47a17 	flds	s15, [r4, #92]
  3d6008:	eef57ac0 	fcmpezs	s15
  3d600c:	eef1fa10 	fmstat
  3d6010:	ee070a10 	fmsr	s14, r0
  3d6014:	4a000002 	bmi	3d6024 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xb9c>
  3d6018:	eeb47ae7 	fcmpes	s14, s15
  3d601c:	eef1fa10 	fmstat
  3d6020:	5a00000e 	bpl	3d6060 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xbd8>
  3d6024:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  3d6028:	ed847a17 	fsts	s14, [r4, #92]
  3d602c:	e2848034 	add	r8, r4, #52	; 0x34
  3d6030:	e5845030 	str	r5, [r4, #48]
  3d6034:	e284c050 	add	ip, r4, #80	; 0x50
  3d6038:	eddd7a10 	flds	s15, [sp, #64]
  3d603c:	ed9d7a0f 	flds	s14, [sp, #60]
  3d6040:	e888000f 	stm	r8, {r0, r1, r2, r3}
  3d6044:	ed847a11 	fsts	s14, [r4, #68]
  3d6048:	e89b0003 	ldm	fp, {r0, r1}
  3d604c:	edc47a12 	fsts	s15, [r4, #72]
  3d6050:	eddd7a11 	flds	s15, [sp, #68]
  3d6054:	edc47a13 	fsts	s15, [r4, #76]
  3d6058:	e88c0003 	stm	ip, {r0, r1}
  3d605c:	e5849058 	str	r9, [r4, #88]
  3d6060:	e5d63738 	ldrb	r3, [r6, #1848]
  3d6064:	e3530000 	cmp	r3, #0	; 0x0
  3d6068:	0afffdba 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d606c:	e1a00005 	mov	r0, r5
  3d6070:	e3e01000 	mvn	r1, #0	; 0x0
  3d6074:	ebff7096 	bl	3b22d4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE>
  3d6078:	e5953024 	ldr	r3, [r5, #36]
  3d607c:	e5932004 	ldr	r2, [r3, #4]
  3d6080:	e3520000 	cmp	r2, #0	; 0x0
  3d6084:	1a0001a6 	bne	3d6724 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x129c>
  3d6088:	edd37a06 	flds	s15, [r3, #24]
  3d608c:	e5952020 	ldr	r2, [r5, #32]
  3d6090:	ed927a09 	flds	s14, [r2, #36]
  3d6094:	ee377a27 	fadds	s14, s14, s15
  3d6098:	ed5f7ac1 	flds	s15, [pc, #-772]
  3d609c:	ee278a27 	fmuls	s16, s14, s15
  3d60a0:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  3d60a4:	ed8d8a00 	fsts	s16, [sp]
  3d60a8:	e3e0c000 	mvn	ip, #0	; 0x0
  3d60ac:	ed5f8ac7 	flds	s17, [pc, #-796]
  3d60b0:	e58dc004 	str	ip, [sp, #4]
  3d60b4:	ebff7487 	bl	3b32d8 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  3d60b8:	e3002000 	movw	r2, #0	; 0x0
  3d60bc:	e28d00b0 	add	r0, sp, #176	; 0xb0
  3d60c0:	ee181a10 	fmrs	r1, s16
  3d60c4:	e34420a0 	movt	r2, #16544	; 0x40a0
  3d60c8:	e3e03000 	mvn	r3, #0	; 0x0
  3d60cc:	eddd7a10 	flds	s15, [sp, #64]
  3d60d0:	edcd8a2e 	fsts	s17, [sp, #184]
  3d60d4:	edcd7a2d 	fsts	s15, [sp, #180]
  3d60d8:	eddd7a0f 	flds	s15, [sp, #60]
  3d60dc:	edcd7a2c 	fsts	s15, [sp, #176]
  3d60e0:	ebff74ac 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  3d60e4:	eddd6a0f 	flds	s13, [sp, #60]
  3d60e8:	ed1f7ad5 	flds	s14, [pc, #-852]
  3d60ec:	eddd7a10 	flds	s15, [sp, #64]
  3d60f0:	ed9d6a94 	flds	s12, [sp, #592]
  3d60f4:	edcd6a29 	fsts	s13, [sp, #164]
  3d60f8:	edcd7a2a 	fsts	s15, [sp, #168]
  3d60fc:	ee466a07 	fmacs	s13, s12, s14
  3d6100:	ed9d6a95 	flds	s12, [sp, #596]
  3d6104:	ee182a10 	fmrs	r2, s16
  3d6108:	e28d00a4 	add	r0, sp, #164	; 0xa4
  3d610c:	e28d1098 	add	r1, sp, #152	; 0x98
  3d6110:	e3e03000 	mvn	r3, #0	; 0x0
  3d6114:	edcd8a28 	fsts	s17, [sp, #160]
  3d6118:	edcd8a2b 	fsts	s17, [sp, #172]
  3d611c:	ee467a07 	fmacs	s15, s12, s14
  3d6120:	edcd6a26 	fsts	s13, [sp, #152]
  3d6124:	edcd7a27 	fsts	s15, [sp, #156]
  3d6128:	ebff7487 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  3d612c:	eafffd89 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6130:	e597300c 	ldr	r3, [r7, #12]
  3d6134:	e3530000 	cmp	r3, #0	; 0x0
  3d6138:	0affff2a 	beq	3d5de8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x960>
  3d613c:	e5d635b0 	ldrb	r3, [r6, #1456]
  3d6140:	e3530000 	cmp	r3, #0	; 0x0
  3d6144:	0afffd83 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6148:	e597300c 	ldr	r3, [r7, #12]
  3d614c:	e3530000 	cmp	r3, #0	; 0x0
  3d6150:	13a03000 	movne	r3, #0	; 0x0
  3d6154:	1587300c 	strne	r3, [r7, #12]
  3d6158:	eafffd7e 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d615c:	ebfee8dc 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3d6160:	e5962000 	ldr	r2, [r6]
  3d6164:	e5943008 	ldr	r3, [r4, #8]
  3d6168:	e59218d0 	ldr	r1, [r2, #2256]
  3d616c:	e59328d0 	ldr	r2, [r3, #2256]
  3d6170:	eb02cfea 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  3d6174:	e3500000 	cmp	r0, #0	; 0x0
  3d6178:	05965000 	ldreq	r5, [r6]
  3d617c:	0afffea4 	beq	3d5c14 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x78c>
  3d6180:	eafffd74 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6184:	ebfee8d2 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3d6188:	e5962000 	ldr	r2, [r6]
  3d618c:	e5943008 	ldr	r3, [r4, #8]
  3d6190:	e59218d0 	ldr	r1, [r2, #2256]
  3d6194:	e59328d0 	ldr	r2, [r3, #2256]
  3d6198:	eb02cfe0 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  3d619c:	e3500000 	cmp	r0, #0	; 0x0
  3d61a0:	05965000 	ldreq	r5, [r6]
  3d61a4:	0afffe07 	beq	3d59c8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x540>
  3d61a8:	eafffd6a 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d61ac:	e5963000 	ldr	r3, [r6]
  3d61b0:	e1a00006 	mov	r0, r6
  3d61b4:	e1a0e00f 	mov	lr, pc
  3d61b8:	e593f144 	ldr	pc, [r3, #324]
  3d61bc:	e3500000 	cmp	r0, #0	; 0x0
  3d61c0:	e58d0030 	str	r0, [sp, #48]
  3d61c4:	1affff84 	bne	3d5fdc <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xb54>
  3d61c8:	e28dc0ec 	add	ip, sp, #236	; 0xec
  3d61cc:	e58dc034 	str	ip, [sp, #52]
  3d61d0:	e59dc030 	ldr	ip, [sp, #48]
  3d61d4:	e28d30f8 	add	r3, sp, #248	; 0xf8
  3d61d8:	e3002000 	movw	r2, #0	; 0x0
  3d61dc:	e1a00003 	mov	r0, r3
  3d61e0:	e28d1f41 	add	r1, sp, #260	; 0x104
  3d61e4:	e34421f0 	movt	r2, #16880	; 0x41f0
  3d61e8:	e58dc260 	str	ip, [sp, #608]
  3d61ec:	eddd7a94 	flds	s15, [sp, #592]
  3d61f0:	e58d302c 	str	r3, [sp, #44]
  3d61f4:	edcd7a41 	fsts	s15, [sp, #260]
  3d61f8:	ed8d9a43 	fsts	s18, [sp, #268]
  3d61fc:	eddd7a95 	flds	s15, [sp, #596]
  3d6200:	edcd7a42 	fsts	s15, [sp, #264]
  3d6204:	eb00798c 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d6208:	e59d302c 	ldr	r3, [sp, #44]
  3d620c:	e28d803c 	add	r8, sp, #60	; 0x3c
  3d6210:	e28da0d4 	add	sl, sp, #212	; 0xd4
  3d6214:	e59d0034 	ldr	r0, [sp, #52]
  3d6218:	e1a02003 	mov	r2, r3
  3d621c:	e1a01008 	mov	r1, r8
  3d6220:	eb00795c 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d6224:	e59d1034 	ldr	r1, [sp, #52]
  3d6228:	e1a0000a 	mov	r0, sl
  3d622c:	e28d20e0 	add	r2, sp, #224	; 0xe0
  3d6230:	eddf7a78 	flds	s15, [pc, #480]
  3d6234:	ed8d9a38 	fsts	s18, [sp, #224]
  3d6238:	edcd7a3a 	fsts	s15, [sp, #232]
  3d623c:	ed8d9a39 	fsts	s18, [sp, #228]
  3d6240:	eb007954 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d6244:	e59d3030 	ldr	r3, [sp, #48]
  3d6248:	e1a0100a 	mov	r1, sl
  3d624c:	e1a00006 	mov	r0, r6
  3d6250:	e28d20c8 	add	r2, sp, #200	; 0xc8
  3d6254:	e3a0e001 	mov	lr, #1	; 0x1
  3d6258:	eddf7a6f 	flds	s15, [pc, #444]
  3d625c:	e28dce26 	add	ip, sp, #608	; 0x260
  3d6260:	ed8d9a33 	fsts	s18, [sp, #204]
  3d6264:	e58de008 	str	lr, [sp, #8]
  3d6268:	edcd7a34 	fsts	s15, [sp, #208]
  3d626c:	e58dc014 	str	ip, [sp, #20]
  3d6270:	ed8d9a32 	fsts	s18, [sp, #200]
  3d6274:	e58de000 	str	lr, [sp]
  3d6278:	e58d3004 	str	r3, [sp, #4]
  3d627c:	e58d300c 	str	r3, [sp, #12]
  3d6280:	e58d3010 	str	r3, [sp, #16]
  3d6284:	e58d3018 	str	r3, [sp, #24]
  3d6288:	ebffd9d1 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d628c:	e3500000 	cmp	r0, #0	; 0x0
  3d6290:	1affff52 	bne	3d5fe0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xb58>
  3d6294:	e59d3260 	ldr	r3, [sp, #608]
  3d6298:	e3530000 	cmp	r3, #0	; 0x0
  3d629c:	0afffd2d 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d62a0:	e5933020 	ldr	r3, [r3, #32]
  3d62a4:	e59330a4 	ldr	r3, [r3, #164]
  3d62a8:	e3530000 	cmp	r3, #0	; 0x0
  3d62ac:	0affff4b 	beq	3d5fe0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xb58>
  3d62b0:	e5933000 	ldr	r3, [r3]
  3d62b4:	e3530000 	cmp	r3, #0	; 0x0
  3d62b8:	0affff48 	beq	3d5fe0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xb58>
  3d62bc:	e593304c 	ldr	r3, [r3, #76]
  3d62c0:	e1c301d8 	ldrd	r0, [r3, #24]
  3d62c4:	e1a02000 	mov	r2, r0
  3d62c8:	e1a03001 	mov	r3, r1
  3d62cc:	e3a00002 	mov	r0, #2	; 0x2
  3d62d0:	e3a01000 	mov	r1, #0	; 0x0
  3d62d4:	e0022000 	and	r2, r2, r0
  3d62d8:	e0033001 	and	r3, r3, r1
  3d62dc:	e1921003 	orrs	r1, r2, r3
  3d62e0:	0afffd1c 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d62e4:	eaffff3d 	b	3d5fe0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xb58>
  3d62e8:	e3a0c000 	mov	ip, #0	; 0x0
  3d62ec:	eaffff12 	b	3d5f3c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xab4>
  3d62f0:	eef08a08 	fconsts	s17, #8
  3d62f4:	e28d8f8f 	add	r8, sp, #572	; 0x23c
  3d62f8:	e1a00008 	mov	r0, r8
  3d62fc:	e1a01005 	mov	r1, r5
  3d6300:	e5953000 	ldr	r3, [r5]
  3d6304:	edd47a04 	flds	s15, [r4, #16]
  3d6308:	e28d7e23 	add	r7, sp, #560	; 0x230
  3d630c:	e28d608c 	add	r6, sp, #140	; 0x8c
  3d6310:	ee278aa8 	fmuls	s16, s15, s17
  3d6314:	e1a0e00f 	mov	lr, pc
  3d6318:	e593f06c 	ldr	pc, [r3, #108]
  3d631c:	e5943008 	ldr	r3, [r4, #8]
  3d6320:	e1a00007 	mov	r0, r7
  3d6324:	e1a01003 	mov	r1, r3
  3d6328:	e5933000 	ldr	r3, [r3]
  3d632c:	e1a0e00f 	mov	lr, pc
  3d6330:	e593f06c 	ldr	pc, [r3, #108]
  3d6334:	e1a01008 	mov	r1, r8
  3d6338:	e1a02007 	mov	r2, r7
  3d633c:	e1a00006 	mov	r0, r6
  3d6340:	eb00794a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d6344:	e1a00006 	mov	r0, r6
  3d6348:	eb0081a5 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3d634c:	edd47a04 	flds	s15, [r4, #16]
  3d6350:	ee677aa8 	fmuls	s15, s15, s17
  3d6354:	eeb77a00 	fconsts	s14, #112
  3d6358:	ee050a10 	fmsr	s10, r0
  3d635c:	ee388a45 	fsubs	s16, s16, s10
  3d6360:	eec87a27 	fdivs	s15, s16, s15
  3d6364:	eef47ac7 	fcmpes	s15, s14
  3d6368:	eef1fa10 	fmstat
  3d636c:	cef07a47 	fcpysgt	s15, s14
  3d6370:	ca000003 	bgt	3d6384 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xefc>
  3d6374:	eef57a40 	fcmpzs	s15
  3d6378:	ed9f7a2a 	flds	s14, [pc, #168]
  3d637c:	eef1fa10 	fmstat
  3d6380:	4ef07a47 	fcpysmi	s15, s14
  3d6384:	e595304c 	ldr	r3, [r5, #76]
  3d6388:	e5d33020 	ldrb	r3, [r3, #32]
  3d638c:	e3530000 	cmp	r3, #0	; 0x0
  3d6390:	1a0000d0 	bne	3d66d8 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1250>
  3d6394:	ed947a05 	flds	s14, [r4, #20]
  3d6398:	eeb87ac7 	fsitos	s14, s14
  3d639c:	e594101c 	ldr	r1, [r4, #28]
  3d63a0:	e3a02006 	mov	r2, #6	; 0x6
  3d63a4:	e594300c 	ldr	r3, [r4, #12]
  3d63a8:	e1a00005 	mov	r0, r5
  3d63ac:	e595c000 	ldr	ip, [r5]
  3d63b0:	e58d1000 	str	r1, [sp]
  3d63b4:	ee677a27 	fmuls	s15, s14, s15
  3d63b8:	eefd7ae7 	ftosizs	s15, s15
  3d63bc:	ee171a90 	fmrs	r1, s15
  3d63c0:	e1a0e00f 	mov	lr, pc
  3d63c4:	e59cf0d0 	ldr	pc, [ip, #208]
  3d63c8:	e595304c 	ldr	r3, [r5, #76]
  3d63cc:	e3a00002 	mov	r0, #2	; 0x2
  3d63d0:	e3a01000 	mov	r1, #0	; 0x0
  3d63d4:	e1c361d8 	ldrd	r6, [r3, #24]
  3d63d8:	e0062000 	and	r2, r6, r0
  3d63dc:	e0073001 	and	r3, r7, r1
  3d63e0:	e1920003 	orrs	r0, r2, r3
  3d63e4:	0afffcdb 	beq	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d63e8:	e5d53a64 	ldrb	r3, [r5, #2660]
  3d63ec:	e3530000 	cmp	r3, #0	; 0x0
  3d63f0:	1afffcd8 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d63f4:	e59f2024 	ldr	r2, [pc, #36]	; 3d6420 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xf98>
  3d63f8:	e594300c 	ldr	r3, [r4, #12]
  3d63fc:	e79f2002 	ldr	r2, [pc, r2]
  3d6400:	e5922000 	ldr	r2, [r2]
  3d6404:	e1530002 	cmp	r3, r2
  3d6408:	0a0000df 	beq	3d678c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1304>
  3d640c:	e1a00005 	mov	r0, r5
  3d6410:	eb06a74c 	bl	580148 <_ZN9Character9setOnFireEv>
  3d6414:	eafffccf 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6418:	42f00000 	.word	0x42f00000
  3d641c:	c2c80000 	.word	0xc2c80000
  3d6420:	00ab27f0 	.word	0x00ab27f0
  3d6424:	47435000 	.word	0x47435000
  3d6428:	00000000 	.word	0x00000000
  3d642c:	42c80000 	.word	0x42c80000
  3d6430:	edd47a05 	flds	s15, [r4, #20]
  3d6434:	eef87ae7 	fsitos	s15, s15
  3d6438:	e594101c 	ldr	r1, [r4, #28]
  3d643c:	e3a02005 	mov	r2, #5	; 0x5
  3d6440:	e595c000 	ldr	ip, [r5]
  3d6444:	e28d703c 	add	r7, sp, #60	; 0x3c
  3d6448:	e594300c 	ldr	r3, [r4, #12]
  3d644c:	e1a00005 	mov	r0, r5
  3d6450:	e58d1000 	str	r1, [sp]
  3d6454:	e28d6f83 	add	r6, sp, #524	; 0x20c
  3d6458:	e28d8c02 	add	r8, sp, #512	; 0x200
  3d645c:	e28daf7a 	add	sl, sp, #488	; 0x1e8
  3d6460:	ed1faa11 	flds	s20, [pc, #-68]
  3d6464:	e28d9f77 	add	r9, sp, #476	; 0x1dc
  3d6468:	ee277a88 	fmuls	s14, s15, s16
  3d646c:	eef57a00 	fconsts	s15, #80
  3d6470:	ee677a27 	fmuls	s15, s14, s15
  3d6474:	eefd7ae7 	ftosizs	s15, s15
  3d6478:	ee171a90 	fmrs	r1, s15
  3d647c:	e1a0e00f 	mov	lr, pc
  3d6480:	e59cf0d0 	ldr	pc, [ip, #208]
  3d6484:	e1a00007 	mov	r0, r7
  3d6488:	e1a01005 	mov	r1, r5
  3d648c:	e5953000 	ldr	r3, [r5]
  3d6490:	e1a0e00f 	mov	lr, pc
  3d6494:	e593f06c 	ldr	pc, [r3, #108]
  3d6498:	e5943008 	ldr	r3, [r4, #8]
  3d649c:	e1a00006 	mov	r0, r6
  3d64a0:	e1a01003 	mov	r1, r3
  3d64a4:	e5933000 	ldr	r3, [r3]
  3d64a8:	e1a0e00f 	mov	lr, pc
  3d64ac:	e593f06c 	ldr	pc, [r3, #108]
  3d64b0:	e1a01007 	mov	r1, r7
  3d64b4:	e1a02006 	mov	r2, r6
  3d64b8:	e1a00008 	mov	r0, r8
  3d64bc:	eb0078eb 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d64c0:	e1a00008 	mov	r0, r8
  3d64c4:	eb0078c3 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d64c8:	e5953000 	ldr	r3, [r5]
  3d64cc:	e28d1f7d 	add	r1, sp, #500	; 0x1f4
  3d64d0:	ee1a2a10 	fmrs	r2, s20
  3d64d4:	e59341ac 	ldr	r4, [r3, #428]
  3d64d8:	edd08a00 	flds	s17, [r0]
  3d64dc:	eef17a68 	fnegs	s15, s17
  3d64e0:	ed909a01 	flds	s18, [r0, #4]
  3d64e4:	edd09a02 	flds	s19, [r0, #8]
  3d64e8:	e1a0000a 	mov	r0, sl
  3d64ec:	eeb17a49 	fnegs	s14, s18
  3d64f0:	edcd7a7d 	fsts	s15, [sp, #500]
  3d64f4:	eef17a69 	fnegs	s15, s19
  3d64f8:	ed8d7a7e 	fsts	s14, [sp, #504]
  3d64fc:	edcd7a7f 	fsts	s15, [sp, #508]
  3d6500:	eb0078cd 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d6504:	e1a00005 	mov	r0, r5
  3d6508:	eb0915c7 	bl	61bc2c <_ZN7Vehicle7getMassEv>
  3d650c:	e1a0100a 	mov	r1, sl
  3d6510:	e1a02000 	mov	r2, r0
  3d6514:	e1a00009 	mov	r0, r9
  3d6518:	eb008062 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3d651c:	e3a0c000 	mov	ip, #0	; 0x0
  3d6520:	e28d2e1d 	add	r2, sp, #464	; 0x1d0
  3d6524:	e58dc000 	str	ip, [sp]
  3d6528:	e1a01009 	mov	r1, r9
  3d652c:	edcd8a74 	fsts	s17, [sp, #464]
  3d6530:	e3e03001 	mvn	r3, #1	; 0x1
  3d6534:	e1a00005 	mov	r0, r5
  3d6538:	edcd9a76 	fsts	s19, [sp, #472]
  3d653c:	ed8d9a75 	fsts	s18, [sp, #468]
  3d6540:	e12fff34 	blx	r4
  3d6544:	e3a01000 	mov	r1, #0	; 0x0
  3d6548:	e5953000 	ldr	r3, [r5]
  3d654c:	e1a00005 	mov	r0, r5
  3d6550:	e1a0e00f 	mov	lr, pc
  3d6554:	e593f1b4 	ldr	pc, [r3, #436]
  3d6558:	e28d0e25 	add	r0, sp, #592	; 0x250
  3d655c:	edcd8a94 	fsts	s17, [sp, #592]
  3d6560:	ed8d9a95 	fsts	s18, [sp, #596]
  3d6564:	ebfecd70 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  3d6568:	ee687a0a 	fmuls	s15, s16, s20
  3d656c:	ed9d7a95 	flds	s14, [sp, #596]
  3d6570:	eddd6a94 	flds	s13, [sp, #592]
  3d6574:	e1a00005 	mov	r0, r5
  3d6578:	ee277a27 	fmuls	s14, s14, s15
  3d657c:	ee667aa7 	fmuls	s15, s13, s15
  3d6580:	ed8d7a95 	fsts	s14, [sp, #596]
  3d6584:	edcd7a94 	fsts	s15, [sp, #592]
  3d6588:	e5953000 	ldr	r3, [r5]
  3d658c:	e1a0e00f 	mov	lr, pc
  3d6590:	e593f08c 	ldr	pc, [r3, #140]
  3d6594:	eddd8a0f 	flds	s17, [sp, #60]
  3d6598:	ed9d8a10 	flds	s16, [sp, #64]
  3d659c:	e5903000 	ldr	r3, [r0]
  3d65a0:	e1a04000 	mov	r4, r0
  3d65a4:	e3530002 	cmp	r3, #2	; 0x2
  3d65a8:	1afffc6a 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d65ac:	e1d030b4 	ldrh	r3, [r0, #4]
  3d65b0:	e3130b01 	tst	r3, #1024	; 0x400
  3d65b4:	1a000000 	bne	3d65bc <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x1134>
  3d65b8:	eb010ef0 	bl	41a180 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1968>
  3d65bc:	ed5f7a66 	flds	s15, [pc, #-408]
  3d65c0:	eec85a27 	fdivs	s11, s16, s15
  3d65c4:	eddd4a94 	flds	s9, [sp, #592]
  3d65c8:	ed944a18 	flds	s8, [r4, #96]
  3d65cc:	ed945a19 	flds	s10, [r4, #100]
  3d65d0:	edd46a12 	flds	s13, [r4, #72]
  3d65d4:	ed946a11 	flds	s12, [r4, #68]
  3d65d8:	ed947a1a 	flds	s14, [r4, #104]
  3d65dc:	eec87aa7 	fdivs	s15, s17, s15
  3d65e0:	ee744a24 	fadds	s9, s8, s9
  3d65e4:	edc44a18 	fsts	s9, [r4, #96]
  3d65e8:	ee756ae6 	fsubs	s13, s11, s13
  3d65ec:	eddd5a95 	flds	s11, [sp, #596]
  3d65f0:	ee755a25 	fadds	s11, s10, s11
  3d65f4:	edc45a19 	fsts	s11, [r4, #100]
  3d65f8:	ee376ac6 	fsubs	s12, s15, s12
  3d65fc:	eddd7a94 	flds	s15, [sp, #592]
  3d6600:	ee667aa7 	fmuls	s15, s13, s15
  3d6604:	eddd6a95 	flds	s13, [sp, #596]
  3d6608:	ee567a26 	fmscs	s15, s12, s13
  3d660c:	ee777a27 	fadds	s15, s14, s15
  3d6610:	edc47a1a 	fsts	s15, [r4, #104]
  3d6614:	eafffc4f 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6618:	e59635ac 	ldr	r3, [r6, #1452]
  3d661c:	e1530005 	cmp	r3, r5
  3d6620:	1afffdf3 	bne	3d5df4 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x96c>
  3d6624:	eafffec7 	b	3d6148 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xcc0>
  3d6628:	ee778aa7 	fadds	s17, s15, s15
  3d662c:	eef48ac7 	fcmpes	s17, s14
  3d6630:	eef1fa10 	fmstat
  3d6634:	cef08a47 	fcpysgt	s17, s14
  3d6638:	cafffc82 	bgt	3d5848 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x3c0>
  3d663c:	eef58a40 	fcmpzs	s17
  3d6640:	ed1f7a88 	flds	s14, [pc, #-544]
  3d6644:	eef1fa10 	fmstat
  3d6648:	4ef08a47 	fcpysmi	s17, s14
  3d664c:	eafffc7d 	b	3d5848 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x3c0>
  3d6650:	e5953024 	ldr	r3, [r5, #36]
  3d6654:	e5931004 	ldr	r1, [r3, #4]
  3d6658:	e3510000 	cmp	r1, #0	; 0x0
  3d665c:	1a000034 	bne	3d6734 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x12ac>
  3d6660:	edd37a05 	flds	s15, [r3, #20]
  3d6664:	ed927a09 	flds	s14, [r2, #36]
  3d6668:	ee377a27 	fadds	s14, s14, s15
  3d666c:	ed5f7a92 	flds	s15, [pc, #-584]
  3d6670:	ee278a27 	fmuls	s16, s14, s15
  3d6674:	eafffde7 	b	3d5e18 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x990>
  3d6678:	e1a00006 	mov	r0, r6
  3d667c:	eb0651a0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d6680:	e3500000 	cmp	r0, #0	; 0x0
  3d6684:	1afffe11 	bne	3d5ed0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa48>
  3d6688:	e5963960 	ldr	r3, [r6, #2400]
  3d668c:	e3530000 	cmp	r3, #0	; 0x0
  3d6690:	0afffe0e 	beq	3d5ed0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa48>
  3d6694:	e5963000 	ldr	r3, [r6]
  3d6698:	e1a00006 	mov	r0, r6
  3d669c:	e1a0e00f 	mov	lr, pc
  3d66a0:	e593f144 	ldr	pc, [r3, #324]
  3d66a4:	e3500000 	cmp	r0, #0	; 0x0
  3d66a8:	1afffe08 	bne	3d5ed0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa48>
  3d66ac:	e5963960 	ldr	r3, [r6, #2400]
  3d66b0:	e28d7058 	add	r7, sp, #88	; 0x58
  3d66b4:	e3a08001 	mov	r8, #1	; 0x1
  3d66b8:	e1a00003 	mov	r0, r3
  3d66bc:	e5933000 	ldr	r3, [r3]
  3d66c0:	e1a0e00f 	mov	lr, pc
  3d66c4:	e593f08c 	ldr	pc, [r3, #140]
  3d66c8:	e280000c 	add	r0, r0, #12	; 0xc
  3d66cc:	e8900003 	ldm	r0, {r0, r1}
  3d66d0:	e8870003 	stm	r7, {r0, r1}
  3d66d4:	eafffe06 	b	3d5ef4 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa6c>
  3d66d8:	ed947a05 	flds	s14, [r4, #20]
  3d66dc:	eeb87ac7 	fsitos	s14, s14
  3d66e0:	e594101c 	ldr	r1, [r4, #28]
  3d66e4:	e1a00005 	mov	r0, r5
  3d66e8:	e594300c 	ldr	r3, [r4, #12]
  3d66ec:	e3a02006 	mov	r2, #6	; 0x6
  3d66f0:	e595c000 	ldr	ip, [r5]
  3d66f4:	e58d1000 	str	r1, [sp]
  3d66f8:	ee277a27 	fmuls	s14, s14, s15
  3d66fc:	eef57a00 	fconsts	s15, #80
  3d6700:	ee677a27 	fmuls	s15, s14, s15
  3d6704:	eefd7ae7 	ftosizs	s15, s15
  3d6708:	ee171a90 	fmrs	r1, s15
  3d670c:	e1a0e00f 	mov	lr, pc
  3d6710:	e59cf0d0 	ldr	pc, [ip, #208]
  3d6714:	e1a00005 	mov	r0, r5
  3d6718:	e3a01001 	mov	r1, #1	; 0x1
  3d671c:	eb0936a9 	bl	6241c8 <_ZN7Vehicle13setFireSwitchEb>
  3d6720:	eafffc0c 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6724:	e3520001 	cmp	r2, #1	; 0x1
  3d6728:	0a00000b 	beq	3d675c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x12d4>
  3d672c:	ed1f8ac3 	flds	s16, [pc, #-780]
  3d6730:	eafffe5a 	b	3d60a0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xc18>
  3d6734:	e3510001 	cmp	r1, #1	; 0x1
  3d6738:	1afffdb6 	bne	3d5e18 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x990>
  3d673c:	e5931074 	ldr	r1, [r3, #116]
  3d6740:	ed927a09 	flds	s14, [r2, #36]
  3d6744:	e0833101 	add	r3, r3, r1, lsl #2
  3d6748:	edd37a15 	flds	s15, [r3, #84]
  3d674c:	ee377a27 	fadds	s14, s14, s15
  3d6750:	ed5f7acb 	flds	s15, [pc, #-812]
  3d6754:	ee278a27 	fmuls	s16, s14, s15
  3d6758:	eafffdae 	b	3d5e18 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x990>
  3d675c:	edd37a15 	flds	s15, [r3, #84]
  3d6760:	e5952020 	ldr	r2, [r5, #32]
  3d6764:	ed927a09 	flds	s14, [r2, #36]
  3d6768:	ee377a27 	fadds	s14, s14, s15
  3d676c:	ed5f7ad2 	flds	s15, [pc, #-840]
  3d6770:	ee278a27 	fmuls	s16, s14, s15
  3d6774:	eafffe49 	b	3d60a0 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xc18>
  3d6778:	e598304c 	ldr	r3, [r8, #76]
  3d677c:	e5d33020 	ldrb	r3, [r3, #32]
  3d6780:	e3530000 	cmp	r3, #0	; 0x0
  3d6784:	1afffbf3 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d6788:	eafffdc7 	b	3d5eac <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa24>
  3d678c:	e1550003 	cmp	r5, r3
  3d6790:	0affff1d 	beq	3d640c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xf84>
  3d6794:	e5952850 	ldr	r2, [r5, #2128]
  3d6798:	e1530002 	cmp	r3, r2
  3d679c:	1affff1a 	bne	3d640c <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xf84>
  3d67a0:	eafffbec 	b	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d67a4:	e5983000 	ldr	r3, [r8]
  3d67a8:	e1a00008 	mov	r0, r8
  3d67ac:	e1a0e00f 	mov	lr, pc
  3d67b0:	e593f098 	ldr	pc, [r3, #152]
  3d67b4:	e3500000 	cmp	r0, #0	; 0x0
  3d67b8:	1afffbe6 	bne	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d67bc:	e5983000 	ldr	r3, [r8]
  3d67c0:	e1a00008 	mov	r0, r8
  3d67c4:	e1a0e00f 	mov	lr, pc
  3d67c8:	e593f0a0 	ldr	pc, [r3, #160]
  3d67cc:	eef77a00 	fconsts	s15, #112
  3d67d0:	ee050a10 	fmsr	s10, r0
  3d67d4:	eeb45ae7 	fcmpes	s10, s15
  3d67d8:	eef1fa10 	fmstat
  3d67dc:	cafffbdd 	bgt	3d5758 <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0x2d0>
  3d67e0:	eafffdb1 	b	3d5eac <_ZN17AABBQueryCallback13ReportFixtureEP9b2Fixture+0xa24>
