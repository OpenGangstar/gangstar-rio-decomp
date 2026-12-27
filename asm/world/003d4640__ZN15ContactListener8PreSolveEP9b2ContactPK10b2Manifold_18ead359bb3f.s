/* _ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold
 * ContactListener::PreSolve(b2Contact*, b2Manifold const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26642
 * Address: 0x003d4640  Size: 0x438
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26642
 * Status: analysis listing
 */

003d4640 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold>:
  3d4640:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3d4644:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3d4648:	e591a030 	ldr	sl, [r1, #48]
  3d464c:	e5915034 	ldr	r5, [r1, #52]
  3d4650:	e1a04001 	mov	r4, r1
  3d4654:	e24dd038 	sub	sp, sp, #56	; 0x38
  3d4658:	e59a2020 	ldr	r2, [sl, #32]
  3d465c:	e595c020 	ldr	ip, [r5, #32]
  3d4660:	e59290a4 	ldr	r9, [r2, #164]
  3d4664:	e59c80a4 	ldr	r8, [ip, #164]
  3d4668:	e5991000 	ldr	r1, [r9]
  3d466c:	e5983000 	ldr	r3, [r8]
  3d4670:	e3510000 	cmp	r1, #0	; 0x0
  3d4674:	0a00003a 	beq	3d4764 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x124>
  3d4678:	e591004c 	ldr	r0, [r1, #76]
  3d467c:	e5d00020 	ldrb	r0, [r0, #32]
  3d4680:	e3500000 	cmp	r0, #0	; 0x0
  3d4684:	11a07001 	movne	r7, r1
  3d4688:	13a00001 	movne	r0, #1	; 0x1
  3d468c:	0a000034 	beq	3d4764 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x124>
  3d4690:	e3530000 	cmp	r3, #0	; 0x0
  3d4694:	0a000036 	beq	3d4774 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x134>
  3d4698:	e593604c 	ldr	r6, [r3, #76]
  3d469c:	e5d66020 	ldrb	r6, [r6, #32]
  3d46a0:	e3560000 	cmp	r6, #0	; 0x0
  3d46a4:	0a000032 	beq	3d4774 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x134>
  3d46a8:	e3500000 	cmp	r0, #0	; 0x0
  3d46ac:	e1a06003 	mov	r6, r3
  3d46b0:	0a0000ec 	beq	3d4a68 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x428>
  3d46b4:	e5d71368 	ldrb	r1, [r7, #872]
  3d46b8:	e3510000 	cmp	r1, #0	; 0x0
  3d46bc:	0a000052 	beq	3d480c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x1cc>
  3d46c0:	e59717d0 	ldr	r1, [r7, #2000]
  3d46c4:	e3510000 	cmp	r1, #0	; 0x0
  3d46c8:	da00004f 	ble	3d480c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x1cc>
  3d46cc:	e59717dc 	ldr	r1, [r7, #2012]
  3d46d0:	e5911000 	ldr	r1, [r1]
  3d46d4:	e3510000 	cmp	r1, #0	; 0x0
  3d46d8:	0a00004b 	beq	3d480c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x1cc>
  3d46dc:	ed929a04 	flds	s18, [r2, #16]
  3d46e0:	edd29a03 	flds	s19, [r2, #12]
  3d46e4:	ed927a12 	flds	s14, [r2, #72]
  3d46e8:	edd26a11 	flds	s13, [r2, #68]
  3d46ec:	ee397a47 	fsubs	s14, s18, s14
  3d46f0:	e5d30368 	ldrb	r0, [r3, #872]
  3d46f4:	edd27a17 	flds	s15, [r2, #92]
  3d46f8:	edd28a15 	flds	s17, [r2, #84]
  3d46fc:	e3500000 	cmp	r0, #0	; 0x0
  3d4700:	ed928a16 	flds	s16, [r2, #88]
  3d4704:	e3a01001 	mov	r1, #1	; 0x1
  3d4708:	e3a06000 	mov	r6, #0	; 0x0
  3d470c:	ee796ae6 	fsubs	s13, s19, s13
  3d4710:	ee478ac7 	fnmacs	s17, s15, s14
  3d4714:	ee078aa6 	fmacs	s16, s15, s13
  3d4718:	1a000044 	bne	3d4830 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x1f0>
  3d471c:	e5d30369 	ldrb	r0, [r3, #873]
  3d4720:	e3500000 	cmp	r0, #0	; 0x0
  3d4724:	11a06003 	movne	r6, r3
  3d4728:	0a00000a 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d472c:	e3510000 	cmp	r1, #0	; 0x0
  3d4730:	0a000008 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d4734:	e5d63369 	ldrb	r3, [r6, #873]
  3d4738:	e3530000 	cmp	r3, #0	; 0x0
  3d473c:	0a000005 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d4740:	e5963374 	ldr	r3, [r6, #884]
  3d4744:	e3530000 	cmp	r3, #0	; 0x0
  3d4748:	0a00004e 	beq	3d4888 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x248>
  3d474c:	e5943004 	ldr	r3, [r4, #4]
  3d4750:	e3c33004 	bic	r3, r3, #4	; 0x4
  3d4754:	e5843004 	str	r3, [r4, #4]
  3d4758:	e28dd038 	add	sp, sp, #56	; 0x38
  3d475c:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3d4760:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3d4764:	e3530000 	cmp	r3, #0	; 0x0
  3d4768:	e3a00000 	mov	r0, #0	; 0x0
  3d476c:	e1a07000 	mov	r7, r0
  3d4770:	1affffc8 	bne	3d4698 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x58>
  3d4774:	e3a02000 	mov	r2, #0	; 0x0
  3d4778:	e1a06002 	mov	r6, r2
  3d477c:	e1922000 	orrs	r2, r2, r0
  3d4780:	0afffff4 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d4784:	e3570000 	cmp	r7, #0	; 0x0
  3d4788:	11a01003 	movne	r1, r3
  3d478c:	01a07006 	moveq	r7, r6
  3d4790:	01a08009 	moveq	r8, r9
  3d4794:	e3510000 	cmp	r1, #0	; 0x0
  3d4798:	1affffee 	bne	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d479c:	e5983010 	ldr	r3, [r8, #16]
  3d47a0:	e3530000 	cmp	r3, #0	; 0x0
  3d47a4:	0affffeb 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d47a8:	e1d330f0 	ldrsh	r3, [r3]
  3d47ac:	e3530002 	cmp	r3, #2	; 0x2
  3d47b0:	1affffe8 	bne	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d47b4:	e59737d0 	ldr	r3, [r7, #2000]
  3d47b8:	e3530000 	cmp	r3, #0	; 0x0
  3d47bc:	daffffe5 	ble	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d47c0:	e59737dc 	ldr	r3, [r7, #2012]
  3d47c4:	e5930000 	ldr	r0, [r3]
  3d47c8:	e3500000 	cmp	r0, #0	; 0x0
  3d47cc:	0affffe1 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d47d0:	eb06594b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d47d4:	e3500000 	cmp	r0, #0	; 0x0
  3d47d8:	0affffde 	beq	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d47dc:	e5973000 	ldr	r3, [r7]
  3d47e0:	e1a00007 	mov	r0, r7
  3d47e4:	e1a0e00f 	mov	lr, pc
  3d47e8:	e593f0a0 	ldr	pc, [r3, #160]
  3d47ec:	e2877e6e 	add	r7, r7, #1760	; 0x6e0
  3d47f0:	e2877008 	add	r7, r7, #8	; 0x8
  3d47f4:	edd77a00 	flds	s15, [r7]
  3d47f8:	ee070a10 	fmsr	s14, r0
  3d47fc:	eeb47a67 	fcmps	s14, s15
  3d4800:	eef1fa10 	fmstat
  3d4804:	caffffd0 	bgt	3d474c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x10c>
  3d4808:	eaffffd2 	b	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d480c:	e5d71369 	ldrb	r1, [r7, #873]
  3d4810:	e5d30368 	ldrb	r0, [r3, #872]
  3d4814:	e3510000 	cmp	r1, #0	; 0x0
  3d4818:	13a01000 	movne	r1, #0	; 0x0
  3d481c:	11a06007 	movne	r6, r7
  3d4820:	01a06001 	moveq	r6, r1
  3d4824:	e3500000 	cmp	r0, #0	; 0x0
  3d4828:	e1a07001 	mov	r7, r1
  3d482c:	0affffba 	beq	3d471c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0xdc>
  3d4830:	e59307d0 	ldr	r0, [r3, #2000]
  3d4834:	e3500000 	cmp	r0, #0	; 0x0
  3d4838:	daffffb7 	ble	3d471c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0xdc>
  3d483c:	e59307dc 	ldr	r0, [r3, #2012]
  3d4840:	e5900000 	ldr	r0, [r0]
  3d4844:	e3500000 	cmp	r0, #0	; 0x0
  3d4848:	0affffb3 	beq	3d471c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0xdc>
  3d484c:	ed9c9a04 	flds	s18, [ip, #16]
  3d4850:	eddc9a03 	flds	s19, [ip, #12]
  3d4854:	ed9c7a12 	flds	s14, [ip, #72]
  3d4858:	eddc6a11 	flds	s13, [ip, #68]
  3d485c:	ee397a47 	fsubs	s14, s18, s14
  3d4860:	eddc7a17 	flds	s15, [ip, #92]
  3d4864:	eddc8a15 	flds	s17, [ip, #84]
  3d4868:	ed9c8a16 	flds	s16, [ip, #88]
  3d486c:	e2561000 	subs	r1, r6, #0	; 0x0
  3d4870:	13a01001 	movne	r1, #1	; 0x1
  3d4874:	e1a07003 	mov	r7, r3
  3d4878:	ee796ae6 	fsubs	s13, s19, s13
  3d487c:	ee478ac7 	fnmacs	s17, s15, s14
  3d4880:	ee078aa6 	fmacs	s16, s15, s13
  3d4884:	eaffffa8 	b	3d472c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0xec>
  3d4888:	e5963518 	ldr	r3, [r6, #1304]
  3d488c:	e3130101 	tst	r3, #1073741824	; 0x40000000
  3d4890:	1affffad 	bne	3d474c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x10c>
  3d4894:	e59a3024 	ldr	r3, [sl, #36]
  3d4898:	e282200c 	add	r2, r2, #12	; 0xc
  3d489c:	e28d0008 	add	r0, sp, #8	; 0x8
  3d48a0:	e2841038 	add	r1, r4, #56	; 0x38
  3d48a4:	e28cc00c 	add	ip, ip, #12	; 0xc
  3d48a8:	e5933008 	ldr	r3, [r3, #8]
  3d48ac:	e58dc000 	str	ip, [sp]
  3d48b0:	e595c024 	ldr	ip, [r5, #36]
  3d48b4:	eddc7a02 	flds	s15, [ip, #8]
  3d48b8:	edcd7a01 	fsts	s15, [sp, #4]
  3d48bc:	eb16426f 	bl	965280 <_ZN15b2WorldManifold10InitializeEPK10b2ManifoldRK11b2TransformfS5_f>
  3d48c0:	e28d002c 	add	r0, sp, #44	; 0x2c
  3d48c4:	e1a01007 	mov	r1, r7
  3d48c8:	e5973000 	ldr	r3, [r7]
  3d48cc:	edddba04 	flds	s23, [sp, #16]
  3d48d0:	ed9dba05 	flds	s22, [sp, #20]
  3d48d4:	e1a0e00f 	mov	lr, pc
  3d48d8:	e593f078 	ldr	pc, [r3, #120]
  3d48dc:	e5973000 	ldr	r3, [r7]
  3d48e0:	e28d0020 	add	r0, sp, #32	; 0x20
  3d48e4:	e1a01007 	mov	r1, r7
  3d48e8:	edddaa0b 	flds	s21, [sp, #44]
  3d48ec:	ee3bba49 	fsubs	s22, s22, s18
  3d48f0:	e1a0e00f 	mov	lr, pc
  3d48f4:	e593f078 	ldr	pc, [r3, #120]
  3d48f8:	ed9daa09 	flds	s20, [sp, #36]
  3d48fc:	ee2a9a0a 	fmuls	s18, s20, s20
  3d4900:	ee0a9aaa 	fmacs	s18, s21, s21
  3d4904:	ee7bbae9 	fsubs	s23, s23, s19
  3d4908:	eef19ac9 	fsqrts	s19, s18
  3d490c:	eef49a69 	fcmps	s19, s19
  3d4910:	eeb07a69 	fcpys	s14, s19
  3d4914:	eef1fa10 	fmstat
  3d4918:	1a000032 	bne	3d49e8 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x3a8>
  3d491c:	ee687a08 	fmuls	s15, s16, s16
  3d4920:	ee487aa8 	fmacs	s15, s17, s17
  3d4924:	eef17ae7 	fsqrts	s15, s15
  3d4928:	ee677a27 	fmuls	s15, s14, s15
  3d492c:	eef57a40 	fcmpzs	s15
  3d4930:	eef1fa10 	fmstat
  3d4934:	1a00001b 	bne	3d49a8 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x368>
  3d4938:	ed9f8a4c 	flds	s16, [pc, #304]
  3d493c:	ee6b8a0b 	fmuls	s17, s22, s22
  3d4940:	ee4b8aab 	fmacs	s17, s23, s23
  3d4944:	eef49a69 	fcmps	s19, s19
  3d4948:	eef18ae8 	fsqrts	s17, s17
  3d494c:	eef1fa10 	fmstat
  3d4950:	0a000002 	beq	3d4960 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x320>
  3d4954:	ee190a10 	fmrs	r0, s18
  3d4958:	ebfe6fb2 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3d495c:	ee090a90 	fmsr	s19, r0
  3d4960:	ee687aa9 	fmuls	s15, s17, s19
  3d4964:	eef57a40 	fcmpzs	s15
  3d4968:	eef1fa10 	fmstat
  3d496c:	1a00002d 	bne	3d4a28 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x3e8>
  3d4970:	ed9f7a3e 	flds	s14, [pc, #248]
  3d4974:	e2877e6f 	add	r7, r7, #1776	; 0x6f0
  3d4978:	e287700c 	add	r7, r7, #12	; 0xc
  3d497c:	edd77a00 	flds	s15, [r7]
  3d4980:	eeb48ae7 	fcmpes	s16, s15
  3d4984:	eef1fa10 	fmstat
  3d4988:	5a00001a 	bpl	3d49f8 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x3b8>
  3d498c:	eeb47ae7 	fcmpes	s14, s15
  3d4990:	eef1fa10 	fmstat
  3d4994:	5a000017 	bpl	3d49f8 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x3b8>
  3d4998:	e5963518 	ldr	r3, [r6, #1304]
  3d499c:	e3833101 	orr	r3, r3, #1073741824	; 0x40000000
  3d49a0:	e5863518 	str	r3, [r6, #1304]
  3d49a4:	eaffff68 	b	3d474c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x10c>
  3d49a8:	ee2a7a08 	fmuls	s14, s20, s16
  3d49ac:	ee0a7aa8 	fmacs	s14, s21, s17
  3d49b0:	eec77a27 	fdivs	s15, s14, s15
  3d49b4:	eeb77a00 	fconsts	s14, #112
  3d49b8:	eef47ac7 	fcmpes	s15, s14
  3d49bc:	eef1fa10 	fmstat
  3d49c0:	cef07a47 	fcpysgt	s15, s14
  3d49c4:	ca000003 	bgt	3d49d8 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x398>
  3d49c8:	eebf7a00 	fconsts	s14, #240
  3d49cc:	eef47a47 	fcmps	s15, s14
  3d49d0:	eef1fa10 	fmstat
  3d49d4:	4ef07a47 	fcpysmi	s15, s14
  3d49d8:	ee170a90 	fmrs	r0, s15
  3d49dc:	ebfe703c 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  3d49e0:	ee080a10 	fmsr	s16, r0
  3d49e4:	eaffffd4 	b	3d493c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x2fc>
  3d49e8:	ee190a10 	fmrs	r0, s18
  3d49ec:	ebfe6f8d 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3d49f0:	ee070a10 	fmsr	s14, r0
  3d49f4:	eaffffc8 	b	3d491c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x2dc>
  3d49f8:	eddf6a1d 	flds	s13, [pc, #116]
  3d49fc:	ee767ae7 	fsubs	s15, s13, s15
  3d4a00:	eeb48ae7 	fcmpes	s16, s15
  3d4a04:	eef1fa10 	fmstat
  3d4a08:	da000002 	ble	3d4a18 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x3d8>
  3d4a0c:	eeb47ae7 	fcmpes	s14, s15
  3d4a10:	eef1fa10 	fmstat
  3d4a14:	caffffdf 	bgt	3d4998 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x358>
  3d4a18:	e5943004 	ldr	r3, [r4, #4]
  3d4a1c:	e3833004 	orr	r3, r3, #4	; 0x4
  3d4a20:	e5843004 	str	r3, [r4, #4]
  3d4a24:	eaffff4b 	b	3d4758 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x118>
  3d4a28:	ee2a7a0b 	fmuls	s14, s20, s22
  3d4a2c:	ee0a7aab 	fmacs	s14, s21, s23
  3d4a30:	eec77a27 	fdivs	s15, s14, s15
  3d4a34:	eeb77a00 	fconsts	s14, #112
  3d4a38:	eef47ac7 	fcmpes	s15, s14
  3d4a3c:	eef1fa10 	fmstat
  3d4a40:	cef07a47 	fcpysgt	s15, s14
  3d4a44:	ca000003 	bgt	3d4a58 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x418>
  3d4a48:	eebf7a00 	fconsts	s14, #240
  3d4a4c:	eef47a47 	fcmps	s15, s14
  3d4a50:	eef1fa10 	fmstat
  3d4a54:	4ef07a47 	fcpysmi	s15, s14
  3d4a58:	ee170a90 	fmrs	r0, s15
  3d4a5c:	ebfe701c 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  3d4a60:	ee070a10 	fmsr	s14, r0
  3d4a64:	eaffffc2 	b	3d4974 <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x334>
  3d4a68:	e3a02001 	mov	r2, #1	; 0x1
  3d4a6c:	eaffff42 	b	3d477c <_ZN15ContactListener8PreSolveEP9b2ContactPK10b2Manifold+0x13c>
  3d4a70:	00000000 	.word	0x00000000
  3d4a74:	40490fdb 	.word	0x40490fdb
