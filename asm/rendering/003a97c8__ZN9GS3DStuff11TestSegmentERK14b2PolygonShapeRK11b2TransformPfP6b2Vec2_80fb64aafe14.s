/* _ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf
 * GS3DStuff::TestSegment(b2PolygonShape const&, b2Transform const&, float*, b2Vec2*, b2Segment const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24177
 * Address: 0x003a97c8  Size: 0x27c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 24177
 * Status: analysis listing
 */

003a97c8 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf>:
  3a97c8:	e92d0070 	push	{r4, r5, r6}
  3a97cc:	e5906074 	ldr	r6, [r0, #116]
  3a97d0:	e1a0c000 	mov	ip, r0
  3a97d4:	e59d000c 	ldr	r0, [sp, #12]
  3a97d8:	e3560002 	cmp	r6, #2	; 0x2
  3a97dc:	0a000055 	beq	3a9938 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x170>
  3a97e0:	ed915a01 	flds	s10, [r1, #4]
  3a97e4:	edd03a01 	flds	s7, [r0, #4]
  3a97e8:	edd04a03 	flds	s9, [r0, #12]
  3a97ec:	ee744ac5 	fsubs	s9, s9, s10
  3a97f0:	ed914a05 	flds	s8, [r1, #20]
  3a97f4:	edd15a03 	flds	s11, [r1, #12]
  3a97f8:	ed917a00 	flds	s14, [r1]
  3a97fc:	ed902a00 	flds	s4, [r0]
  3a9800:	edd06a02 	flds	s13, [r0, #8]
  3a9804:	edd17a02 	flds	s15, [r1, #8]
  3a9808:	ed916a04 	flds	s12, [r1, #16]
  3a980c:	e3560000 	cmp	r6, #0	; 0x0
  3a9810:	ee335ac5 	fsubs	s10, s7, s10
  3a9814:	ee642a24 	fmuls	s5, s8, s9
  3a9818:	ee653a04 	fmuls	s7, s10, s8
  3a981c:	ee253aa4 	fmuls	s6, s11, s9
  3a9820:	ee254a25 	fmuls	s8, s10, s11
  3a9824:	ee766ac7 	fsubs	s13, s13, s14
  3a9828:	ee327a47 	fsubs	s14, s4, s14
  3a982c:	ee462a26 	fmacs	s5, s12, s13
  3a9830:	ee473a06 	fmacs	s7, s14, s12
  3a9834:	ee073aa6 	fmacs	s6, s15, s13
  3a9838:	ee074a27 	fmacs	s8, s14, s15
  3a983c:	ee722ae3 	fsubs	s5, s5, s7
  3a9840:	ee333a44 	fsubs	s6, s6, s8
  3a9844:	da000026 	ble	3a98e4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x11c>
  3a9848:	e1a0400c 	mov	r4, ip
  3a984c:	e3a05000 	mov	r5, #0	; 0x0
  3a9850:	e3e00000 	mvn	r0, #0	; 0x0
  3a9854:	eddd4a04 	flds	s9, [sp, #16]
  3a9858:	ed9f5a78 	flds	s10, [pc, #480]
  3a985c:	ea000001 	b	3a9868 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0xa0>
  3a9860:	e1550006 	cmp	r5, r6
  3a9864:	0a000021 	beq	3a98f0 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x128>
  3a9868:	ed947a0e 	flds	s14, [r4, #56]
  3a986c:	ee627a87 	fmuls	s15, s5, s14
  3a9870:	edd46a0d 	flds	s13, [r4, #52]
  3a9874:	edd45a06 	flds	s11, [r4, #24]
  3a9878:	ed946a05 	flds	s12, [r4, #20]
  3a987c:	ee437a26 	fmacs	s15, s6, s13
  3a9880:	ee755ae3 	fsubs	s11, s11, s7
  3a9884:	ee257a87 	fmuls	s14, s11, s14
  3a9888:	ee366a44 	fsubs	s12, s12, s8
  3a988c:	eef57ac0 	fcmpezs	s15
  3a9890:	ee067a26 	fmacs	s14, s12, s13
  3a9894:	eef1fa10 	fmstat
  3a9898:	5a000005 	bpl	3a98b4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0xec>
  3a989c:	ee656a27 	fmuls	s13, s10, s15
  3a98a0:	eef46ac7 	fcmpes	s13, s14
  3a98a4:	eef1fa10 	fmstat
  3a98a8:	c1a00005 	movgt	r0, r5
  3a98ac:	ce875a27 	fdivsgt	s10, s14, s15
  3a98b0:	ca000006 	bgt	3a98d0 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x108>
  3a98b4:	eef57ac0 	fcmpezs	s15
  3a98b8:	eef1fa10 	fmstat
  3a98bc:	da000003 	ble	3a98d0 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x108>
  3a98c0:	ee646aa7 	fmuls	s13, s9, s15
  3a98c4:	eef46ac7 	fcmpes	s13, s14
  3a98c8:	eef1fa10 	fmstat
  3a98cc:	cec74a27 	fdivsgt	s9, s14, s15
  3a98d0:	eef44ac5 	fcmpes	s9, s10
  3a98d4:	e2855001 	add	r5, r5, #1	; 0x1
  3a98d8:	e2844008 	add	r4, r4, #8	; 0x8
  3a98dc:	eef1fa10 	fmstat
  3a98e0:	5affffde 	bpl	3a9860 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x98>
  3a98e4:	e3e00000 	mvn	r0, #0	; 0x0
  3a98e8:	e8bd0070 	pop	{r4, r5, r6}
  3a98ec:	e12fff1e 	bx	lr
  3a98f0:	e3700001 	cmn	r0, #1	; 0x1
  3a98f4:	0afffffb 	beq	3a98e8 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x120>
  3a98f8:	e2804006 	add	r4, r0, #6	; 0x6
  3a98fc:	ed825a00 	fsts	s10, [r2]
  3a9900:	ed917a05 	flds	s14, [r1, #20]
  3a9904:	ed915a04 	flds	s10, [r1, #16]
  3a9908:	e08cc184 	add	ip, ip, r4, lsl #3
  3a990c:	eddc7a02 	flds	s15, [ip, #8]
  3a9910:	ee277a87 	fmuls	s14, s15, s14
  3a9914:	eddc6a01 	flds	s13, [ip, #4]
  3a9918:	ed916a02 	flds	s12, [r1, #8]
  3a991c:	edd15a03 	flds	s11, [r1, #12]
  3a9920:	ee677a85 	fmuls	s15, s15, s10
  3a9924:	ee067aa5 	fmacs	s14, s13, s11
  3a9928:	ee467a86 	fmacs	s15, s13, s12
  3a992c:	ed837a01 	fsts	s14, [r3, #4]
  3a9930:	edc37a00 	fsts	s15, [r3]
  3a9934:	eaffffeb 	b	3a98e8 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x120>
  3a9938:	edd17a01 	flds	s15, [r1, #4]
  3a993c:	ed906a03 	flds	s12, [r0, #12]
  3a9940:	ed902a01 	flds	s4, [r0, #4]
  3a9944:	ee366a67 	fsubs	s12, s12, s15
  3a9948:	ed917a05 	flds	s14, [r1, #20]
  3a994c:	edd14a00 	flds	s9, [r1]
  3a9950:	ed901a00 	flds	s2, [r0]
  3a9954:	edd02a02 	flds	s5, [r0, #8]
  3a9958:	edd16a03 	flds	s13, [r1, #12]
  3a995c:	edd11a04 	flds	s3, [r1, #16]
  3a9960:	ed915a02 	flds	s10, [r1, #8]
  3a9964:	ed9c3a05 	flds	s6, [ip, #20]
  3a9968:	eddc5a07 	flds	s11, [ip, #28]
  3a996c:	ed9c4a06 	flds	s8, [ip, #24]
  3a9970:	eddc3a08 	flds	s7, [ip, #32]
  3a9974:	ee322a67 	fsubs	s4, s4, s15
  3a9978:	ee677a06 	fmuls	s15, s14, s12
  3a997c:	ee227a07 	fmuls	s14, s4, s14
  3a9980:	ee722ae4 	fsubs	s5, s5, s9
  3a9984:	ee714a64 	fsubs	s9, s2, s9
  3a9988:	ee417aa2 	fmacs	s15, s3, s5
  3a998c:	ee266a86 	fmuls	s12, s13, s12
  3a9990:	ee047aa1 	fmacs	s14, s9, s3
  3a9994:	ee626a26 	fmuls	s13, s4, s13
  3a9998:	ee056a22 	fmacs	s12, s10, s5
  3a999c:	ee446a85 	fmacs	s13, s9, s10
  3a99a0:	ee755ac3 	fsubs	s11, s11, s6
  3a99a4:	ee774ac7 	fsubs	s9, s15, s14
  3a99a8:	ee657aa4 	fmuls	s15, s11, s9
  3a99ac:	ee733ac4 	fsubs	s7, s7, s8
  3a99b0:	ee365a66 	fsubs	s10, s12, s13
  3a99b4:	ee537a85 	fmscs	s15, s7, s10
  3a99b8:	eef57a40 	fcmpzs	s15
  3a99bc:	eef1fa10 	fmstat
  3a99c0:	0affffc7 	beq	3a98e4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x11c>
  3a99c4:	ee766ac3 	fsubs	s13, s13, s6
  3a99c8:	ee236aa6 	fmuls	s12, s7, s13
  3a99cc:	ee377a44 	fsubs	s14, s14, s8
  3a99d0:	ee156a87 	fmscs	s12, s11, s14
  3a99d4:	ee866a27 	fdivs	s12, s12, s15
  3a99d8:	eeb56ac0 	fcmpezs	s12
  3a99dc:	eef1fa10 	fmstat
  3a99e0:	baffffbf 	blt	3a98e4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x11c>
  3a99e4:	eef75a00 	fconsts	s11, #112
  3a99e8:	eeb46ae5 	fcmpes	s12, s11
  3a99ec:	eef1fa10 	fmstat
  3a99f0:	8affffbb 	bhi	3a98e4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x11c>
  3a99f4:	ee646aa6 	fmuls	s13, s9, s13
  3a99f8:	ee556a07 	fmscs	s13, s10, s14
  3a99fc:	eec67aa7 	fdivs	s15, s13, s15
  3a9a00:	eef57ac0 	fcmpezs	s15
  3a9a04:	eef1fa10 	fmstat
  3a9a08:	baffffb5 	blt	3a98e4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x11c>
  3a9a0c:	eef47ae5 	fcmpes	s15, s11
  3a9a10:	eef1fa10 	fmstat
  3a9a14:	8affffb2 	bhi	3a98e4 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x11c>
  3a9a18:	ed826a00 	fsts	s12, [r2]
  3a9a1c:	e3a00000 	mov	r0, #0	; 0x0
  3a9a20:	eddc7a0e 	flds	s15, [ip, #56]
  3a9a24:	ed917a05 	flds	s14, [r1, #20]
  3a9a28:	ed915a04 	flds	s10, [r1, #16]
  3a9a2c:	ee277a87 	fmuls	s14, s15, s14
  3a9a30:	eddc6a0d 	flds	s13, [ip, #52]
  3a9a34:	ed916a02 	flds	s12, [r1, #8]
  3a9a38:	edd15a03 	flds	s11, [r1, #12]
  3a9a3c:	eaffffb7 	b	3a9920 <_ZN9GS3DStuff11TestSegmentERK14b2PolygonShapeRK11b2TransformPfP6b2Vec2RK9b2Segmentf+0x158>
  3a9a40:	00000000 	.word	0x00000000
