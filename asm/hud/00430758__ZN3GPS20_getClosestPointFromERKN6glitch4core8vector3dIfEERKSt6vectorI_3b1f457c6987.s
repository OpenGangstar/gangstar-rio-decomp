/* _ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj
 * GPS::_getClosestPointFrom(glitch::core::vector3d<float> const&, std::vector<glitch::core::vector3d<float>, GameAllocator<glitch::core::vector3d<float> > > const&, glitch::core::vector3d<float>&, unsigned int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26466
 * Address: 0x00430758  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 26466
 * Status: analysis listing
 */

00430758 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj>:
  430758:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  43075c:	ed2d8b02 	vstmdb	sp!, {d8}
  430760:	e8920011 	ldm	r2, {r0, r4}
  430764:	e59da020 	ldr	sl, [sp, #32]
  430768:	e1500004 	cmp	r0, r4
  43076c:	0a000084 	beq	430984 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x22c>
  430770:	ed907a00 	flds	s14, [r0]
  430774:	ed837a00 	fsts	s14, [r3]
  430778:	edd06a01 	flds	s13, [r0, #4]
  43077c:	edc36a01 	fsts	s13, [r3, #4]
  430780:	edd07a02 	flds	s15, [r0, #8]
  430784:	edc37a02 	fsts	s15, [r3, #8]
  430788:	ed916a01 	flds	s12, [r1, #4]
  43078c:	ee766a66 	fsubs	s13, s12, s13
  430790:	edd15a00 	flds	s11, [r1]
  430794:	ed916a02 	flds	s12, [r1, #8]
  430798:	e0604004 	rsb	r4, r0, r4
  43079c:	e3a0c000 	mov	ip, #0	; 0x0
  4307a0:	e1a0000c 	mov	r0, ip
  4307a4:	e58ac000 	str	ip, [sl]
  4307a8:	e1a04144 	asr	r4, r4, #2
  4307ac:	e0848104 	add	r8, r4, r4, lsl #2
  4307b0:	e0888208 	add	r8, r8, r8, lsl #4
  4307b4:	ee662aa6 	fmuls	s5, s13, s13
  4307b8:	e0888408 	add	r8, r8, r8, lsl #8
  4307bc:	e0888808 	add	r8, r8, r8, lsl #16
  4307c0:	e0848088 	add	r8, r4, r8, lsl #1
  4307c4:	e2488001 	sub	r8, r8, #1	; 0x1
  4307c8:	ee357ac7 	fsubs	s14, s11, s14
  4307cc:	ee472a07 	fmacs	s5, s14, s14
  4307d0:	ee767a67 	fsubs	s15, s12, s15
  4307d4:	ee472aa7 	fmacs	s5, s15, s15
  4307d8:	eef78a00 	fconsts	s17, #112
  4307dc:	e15c0008 	cmp	ip, r8
  4307e0:	aa000043 	bge	4308f4 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x19c>
  4307e4:	e5924000 	ldr	r4, [r2]
  4307e8:	e1a0700c 	mov	r7, ip
  4307ec:	e28cc001 	add	ip, ip, #1	; 0x1
  4307f0:	e0845000 	add	r5, r4, r0
  4307f4:	e280000c 	add	r0, r0, #12	; 0xc
  4307f8:	e0846000 	add	r6, r4, r0
  4307fc:	edd57a00 	flds	s15, [r5]
  430800:	edd65a00 	flds	s11, [r6]
  430804:	eef47a65 	fcmps	s15, s11
  430808:	e1a04006 	mov	r4, r6
  43080c:	eef1fa10 	fmstat
  430810:	0a00003a 	beq	430900 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x1a8>
  430814:	ed956a02 	flds	s12, [r5, #8]
  430818:	edd64a02 	flds	s9, [r6, #8]
  43081c:	edd56a01 	flds	s13, [r5, #4]
  430820:	ed965a01 	flds	s10, [r6, #4]
  430824:	ee353a66 	fsubs	s6, s10, s13
  430828:	edd11a00 	flds	s3, [r1]
  43082c:	ed911a01 	flds	s2, [r1, #4]
  430830:	ed912a02 	flds	s4, [r1, #8]
  430834:	ee237a03 	fmuls	s14, s6, s6
  430838:	ee753ae7 	fsubs	s7, s11, s15
  43083c:	ee037aa3 	fmacs	s14, s7, s7
  430840:	ee344ac6 	fsubs	s8, s9, s12
  430844:	ee047a04 	fmacs	s14, s8, s8
  430848:	eeb17ac7 	fsqrts	s14, s14
  43084c:	eeb57a40 	fcmpzs	s14
  430850:	eef1fa10 	fmstat
  430854:	1a000036 	bne	430934 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x1dc>
  430858:	eef07a65 	fcpys	s15, s11
  43085c:	eef06a45 	fcpys	s13, s10
  430860:	eeb06a64 	fcpys	s12, s9
  430864:	ee317a66 	fsubs	s14, s2, s13
  430868:	ee277a07 	fmuls	s14, s14, s14
  43086c:	ee315ae7 	fsubs	s10, s3, s15
  430870:	ee057a05 	fmacs	s14, s10, s10
  430874:	ee725a46 	fsubs	s11, s4, s12
  430878:	ee057aa5 	fmacs	s14, s11, s11
  43087c:	eef42ac7 	fcmpes	s5, s14
  430880:	eef1fa10 	fmstat
  430884:	daffffd4 	ble	4307dc <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x84>
  430888:	edc37a00 	fsts	s15, [r3]
  43088c:	edc36a01 	fsts	s13, [r3, #4]
  430890:	ed836a02 	fsts	s12, [r3, #8]
  430894:	e58a7000 	str	r7, [sl]
  430898:	e5924000 	ldr	r4, [r2]
  43089c:	edd36a00 	flds	s13, [r3]
  4308a0:	e0845000 	add	r5, r4, r0
  4308a4:	edd57a00 	flds	s15, [r5]
  4308a8:	eef46a67 	fcmps	s13, s15
  4308ac:	e1a04005 	mov	r4, r5
  4308b0:	eef1fa10 	fmstat
  4308b4:	1a00000b 	bne	4308e8 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x190>
  4308b8:	edd36a01 	flds	s13, [r3, #4]
  4308bc:	edd57a01 	flds	s15, [r5, #4]
  4308c0:	eef46a67 	fcmps	s13, s15
  4308c4:	eef1fa10 	fmstat
  4308c8:	1a000006 	bne	4308e8 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x190>
  4308cc:	edd57a02 	flds	s15, [r5, #8]
  4308d0:	edd36a02 	flds	s13, [r3, #8]
  4308d4:	eef46a67 	fcmps	s13, s15
  4308d8:	eef1fa10 	fmstat
  4308dc:	058ac000 	streq	ip, [sl]
  4308e0:	0ef02a47 	fcpyseq	s5, s14
  4308e4:	0affffbc 	beq	4307dc <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x84>
  4308e8:	e15c0008 	cmp	ip, r8
  4308ec:	eef02a47 	fcpys	s5, s14
  4308f0:	baffffbb 	blt	4307e4 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x8c>
  4308f4:	ecbd8b02 	vldmia	sp!, {d8}
  4308f8:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  4308fc:	e12fff1e 	bx	lr
  430900:	edd56a01 	flds	s13, [r5, #4]
  430904:	ed965a01 	flds	s10, [r6, #4]
  430908:	eef46a45 	fcmps	s13, s10
  43090c:	eef1fa10 	fmstat
  430910:	1d956a02 	fldsne	s12, [r5, #8]
  430914:	1dd64a02 	fldsne	s9, [r6, #8]
  430918:	1affffc1 	bne	430824 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0xcc>
  43091c:	ed956a02 	flds	s12, [r5, #8]
  430920:	edd64a02 	flds	s9, [r6, #8]
  430924:	eeb46a64 	fcmps	s12, s9
  430928:	eef1fa10 	fmstat
  43092c:	0affffaa 	beq	4307dc <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x84>
  430930:	eaffffbb 	b	430824 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0xcc>
  430934:	eec80a87 	fdivs	s1, s17, s14
  430938:	ee233a20 	fmuls	s6, s6, s1
  43093c:	ee318a66 	fsubs	s16, s2, s13
  430940:	ee230aa0 	fmuls	s0, s7, s1
  430944:	ee683a03 	fmuls	s7, s16, s6
  430948:	ee318ae7 	fsubs	s16, s3, s15
  43094c:	ee483a00 	fmacs	s7, s16, s0
  430950:	ee244a20 	fmuls	s8, s8, s1
  430954:	ee720a46 	fsubs	s1, s4, s12
  430958:	ee403a84 	fmacs	s7, s1, s8
  43095c:	eef53ac0 	fcmpezs	s7
  430960:	eef1fa10 	fmstat
  430964:	4affffbe 	bmi	430864 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x10c>
  430968:	eef43ac7 	fcmpes	s7, s14
  43096c:	eef1fa10 	fmstat
  430970:	de036a84 	fmacsle	s12, s7, s8
  430974:	de437a80 	fmacsle	s15, s7, s0
  430978:	de436a83 	fmacsle	s13, s7, s6
  43097c:	caffffb5 	bgt	430858 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x100>
  430980:	eaffffb7 	b	430864 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x10c>
  430984:	eddf7a05 	flds	s15, [pc, #20]
  430988:	e3e02000 	mvn	r2, #0	; 0x0
  43098c:	e58a2000 	str	r2, [sl]
  430990:	edc37a02 	fsts	s15, [r3, #8]
  430994:	edc37a00 	fsts	s15, [r3]
  430998:	edc37a01 	fsts	s15, [r3, #4]
  43099c:	eaffffd4 	b	4308f4 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj+0x19c>
  4309a0:	00000000 	.word	0x00000000
