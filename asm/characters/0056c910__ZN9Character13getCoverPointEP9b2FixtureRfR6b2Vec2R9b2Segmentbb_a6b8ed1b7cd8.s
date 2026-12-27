/* _ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb
 * Character::getCoverPoint(b2Fixture*, float&, b2Vec2&, b2Segment&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17300
 * Address: 0x0056c910  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17300
 * Status: analysis listing
 */

0056c910 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb>:
  56c910:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  56c914:	e2504000 	subs	r4, r0, #0	; 0x0
  56c918:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  56c91c:	e1a05002 	mov	r5, r2
  56c920:	e1a0c003 	mov	ip, r3
  56c924:	e1a06001 	mov	r6, r1
  56c928:	e5dd2050 	ldrb	r2, [sp, #80]
  56c92c:	e5dd3054 	ldrb	r3, [sp, #84]
  56c930:	1a000003 	bne	56c944 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x34>
  56c934:	e3e03000 	mvn	r3, #0	; 0x0
  56c938:	e1a00003 	mov	r0, r3
  56c93c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  56c940:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  56c944:	e5940024 	ldr	r0, [r4, #36]
  56c948:	e5901004 	ldr	r1, [r0, #4]
  56c94c:	e3510000 	cmp	r1, #0	; 0x0
  56c950:	1a000038 	bne	56ca38 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x128>
  56c954:	e3520000 	cmp	r2, #0	; 0x0
  56c958:	1a00000e 	bne	56c998 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x88>
  56c95c:	e5942020 	ldr	r2, [r4, #32]
  56c960:	ed906a03 	flds	s12, [r0, #12]
  56c964:	ed927a05 	flds	s14, [r2, #20]
  56c968:	edd27a03 	flds	s15, [r2, #12]
  56c96c:	edd24a06 	flds	s9, [r2, #24]
  56c970:	ee467a07 	fmacs	s15, s12, s14
  56c974:	ed927a04 	flds	s14, [r2, #16]
  56c978:	edd06a04 	flds	s13, [r0, #16]
  56c97c:	ed925a08 	flds	s10, [r2, #32]
  56c980:	edd25a07 	flds	s11, [r2, #28]
  56c984:	ee067a24 	fmacs	s14, s12, s9
  56c988:	ee467aa5 	fmacs	s15, s13, s11
  56c98c:	ee067a85 	fmacs	s14, s13, s10
  56c990:	edcc7a02 	fsts	s15, [ip, #8]
  56c994:	ed8c7a03 	fsts	s14, [ip, #12]
  56c998:	e3530000 	cmp	r3, #0	; 0x0
  56c99c:	0a00000b 	beq	56c9d0 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0xc0>
  56c9a0:	ed9c7a00 	flds	s14, [ip]
  56c9a4:	eddc7a01 	flds	s15, [ip, #4]
  56c9a8:	ed9c6a02 	flds	s12, [ip, #8]
  56c9ac:	eddc6a03 	flds	s13, [ip, #12]
  56c9b0:	ee366a47 	fsubs	s12, s12, s14
  56c9b4:	ee766ae7 	fsubs	s13, s13, s15
  56c9b8:	ee366a06 	fadds	s12, s12, s12
  56c9bc:	ee766aa6 	fadds	s13, s13, s13
  56c9c0:	ee367a07 	fadds	s14, s12, s14
  56c9c4:	ee767aa7 	fadds	s15, s13, s15
  56c9c8:	ed8c7a00 	fsts	s14, [ip]
  56c9cc:	edcc7a01 	fsts	s15, [ip, #4]
  56c9d0:	eef77a00 	fconsts	s15, #112
  56c9d4:	e89c0003 	ldm	ip, {r0, r1}
  56c9d8:	e28d200c 	add	r2, sp, #12	; 0xc
  56c9dc:	e28cc008 	add	ip, ip, #8	; 0x8
  56c9e0:	e28d3014 	add	r3, sp, #20	; 0x14
  56c9e4:	e28d7028 	add	r7, sp, #40	; 0x28
  56c9e8:	e8820003 	stm	r2, {r0, r1}
  56c9ec:	e89c0003 	ldm	ip, {r0, r1}
  56c9f0:	e8830003 	stm	r3, {r0, r1}
  56c9f4:	e1a01007 	mov	r1, r7
  56c9f8:	edcd7a09 	fsts	s15, [sp, #36]
  56c9fc:	e594c024 	ldr	ip, [r4, #36]
  56ca00:	e5943020 	ldr	r3, [r4, #32]
  56ca04:	e1a0000c 	mov	r0, ip
  56ca08:	e283300c 	add	r3, r3, #12	; 0xc
  56ca0c:	e59cc000 	ldr	ip, [ip]
  56ca10:	e1a0e00f 	mov	lr, pc
  56ca14:	e59cf014 	ldr	pc, [ip, #20]
  56ca18:	e3500000 	cmp	r0, #0	; 0x0
  56ca1c:	0affffc4 	beq	56c934 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x24>
  56ca20:	e8970003 	ldm	r7, {r0, r1}
  56ca24:	eddd7a0c 	flds	s15, [sp, #48]
  56ca28:	e3e03001 	mvn	r3, #1	; 0x1
  56ca2c:	edc67a00 	fsts	s15, [r6]
  56ca30:	e8850003 	stm	r5, {r0, r1}
  56ca34:	eaffffbf 	b	56c938 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x28>
  56ca38:	e3510001 	cmp	r1, #1	; 0x1
  56ca3c:	1affffbc 	bne	56c934 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x24>
  56ca40:	e3520000 	cmp	r2, #0	; 0x0
  56ca44:	028c2008 	addeq	r2, ip, #8	; 0x8
  56ca48:	05941020 	ldreq	r1, [r4, #32]
  56ca4c:	0281100c 	addeq	r1, r1, #12	; 0xc
  56ca50:	08910003 	ldmeq	r1, {r0, r1}
  56ca54:	08820003 	stmeq	r2, {r0, r1}
  56ca58:	e3530000 	cmp	r3, #0	; 0x0
  56ca5c:	0a00000b 	beq	56ca90 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x180>
  56ca60:	ed9c7a00 	flds	s14, [ip]
  56ca64:	eddc7a01 	flds	s15, [ip, #4]
  56ca68:	ed9c6a02 	flds	s12, [ip, #8]
  56ca6c:	eddc6a03 	flds	s13, [ip, #12]
  56ca70:	ee366a47 	fsubs	s12, s12, s14
  56ca74:	ee766ae7 	fsubs	s13, s13, s15
  56ca78:	ee366a06 	fadds	s12, s12, s12
  56ca7c:	ee766aa6 	fadds	s13, s13, s13
  56ca80:	ee367a07 	fadds	s14, s12, s14
  56ca84:	ee767aa7 	fadds	s15, s13, s15
  56ca88:	ed8c7a00 	fsts	s14, [ip]
  56ca8c:	edcc7a01 	fsts	s15, [ip, #4]
  56ca90:	eef77a00 	fconsts	s15, #112
  56ca94:	e5941020 	ldr	r1, [r4, #32]
  56ca98:	e5940024 	ldr	r0, [r4, #36]
  56ca9c:	e1a03005 	mov	r3, r5
  56caa0:	e1a02006 	mov	r2, r6
  56caa4:	e281100c 	add	r1, r1, #12	; 0xc
  56caa8:	e58dc000 	str	ip, [sp]
  56caac:	edcd7a01 	fsts	s15, [sp, #4]
  56cab0:	ebf8f344 	bl	3a97c8 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf>
  56cab4:	e1a03000 	mov	r3, r0
  56cab8:	eaffff9e 	b	56c938 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb+0x28>
