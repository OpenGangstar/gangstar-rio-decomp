/* _ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_
 * Helicopter::isPointInB2Poly(b2Vec2 const*, int, b2Vec2 const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19200
 * Address: 0x004e88cc  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 19200
 * Status: analysis listing
 */

004e88cc <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_>:
  4e88cc:	e3520000 	cmp	r2, #0	; 0x0
  4e88d0:	edd14a05 	flds	s9, [r1, #20]
  4e88d4:	ed917a00 	flds	s14, [r1]
  4e88d8:	edd17a01 	flds	s15, [r1, #4]
  4e88dc:	ed916a02 	flds	s12, [r1, #8]
  4e88e0:	edd15a03 	flds	s11, [r1, #12]
  4e88e4:	ed914a04 	flds	s8, [r1, #16]
  4e88e8:	da000018 	ble	4e8950 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4e88ec:	ed935a00 	flds	s10, [r3]
  4e88f0:	ee755ae7 	fsubs	s11, s11, s15
  4e88f4:	edd36a01 	flds	s13, [r3, #4]
  4e88f8:	ee355a47 	fsubs	s10, s10, s14
  4e88fc:	ee255a25 	fmuls	s10, s10, s11
  4e8900:	ee366a47 	fsubs	s12, s12, s14
  4e8904:	ee855a06 	fdivs	s10, s10, s12
  4e8908:	ee766ae7 	fsubs	s13, s13, s15
  4e890c:	ee766ac5 	fsubs	s13, s13, s10
  4e8910:	eef56ac0 	fcmpezs	s13
  4e8914:	eef1fa10 	fmstat
  4e8918:	eef56a40 	fcmpzs	s13
  4e891c:	53a01000 	movpl	r1, #0	; 0x0
  4e8920:	43a01001 	movmi	r1, #1	; 0x1
  4e8924:	d3a03000 	movle	r3, #0	; 0x0
  4e8928:	c3a03001 	movgt	r3, #1	; 0x1
  4e892c:	eef1fa10 	fmstat
  4e8930:	0a000006 	beq	4e8950 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4e8934:	e3510000 	cmp	r1, #0	; 0x0
  4e8938:	1a000006 	bne	4e8958 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x8c>
  4e893c:	e3530000 	cmp	r3, #0	; 0x0
  4e8940:	1a000014 	bne	4e8998 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xcc>
  4e8944:	e2833001 	add	r3, r3, #1	; 0x1
  4e8948:	e1530002 	cmp	r3, r2
  4e894c:	1afffffc 	bne	4e8944 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x78>
  4e8950:	e3a00001 	mov	r0, #1	; 0x1
  4e8954:	e12fff1e 	bx	lr
  4e8958:	e3530000 	cmp	r3, #0	; 0x0
  4e895c:	1a000019 	bne	4e89c8 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xfc>
  4e8960:	ee347a47 	fsubs	s14, s8, s14
  4e8964:	ee257a87 	fmuls	s14, s11, s14
  4e8968:	ee877a06 	fdivs	s14, s14, s12
  4e896c:	ee747ae7 	fsubs	s15, s9, s15
  4e8970:	ee777ac7 	fsubs	s15, s15, s14
  4e8974:	ea000001 	b	4e8980 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xb4>
  4e8978:	e1530002 	cmp	r3, r2
  4e897c:	0afffff3 	beq	4e8950 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4e8980:	eef57ac0 	fcmpezs	s15
  4e8984:	e2833001 	add	r3, r3, #1	; 0x1
  4e8988:	eef1fa10 	fmstat
  4e898c:	dafffff9 	ble	4e8978 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xac>
  4e8990:	e3a00000 	mov	r0, #0	; 0x0
  4e8994:	e12fff1e 	bx	lr
  4e8998:	ee347a47 	fsubs	s14, s8, s14
  4e899c:	ee257a87 	fmuls	s14, s11, s14
  4e89a0:	ee877a06 	fdivs	s14, s14, s12
  4e89a4:	ee747ae7 	fsubs	s15, s9, s15
  4e89a8:	ee777ac7 	fsubs	s15, s15, s14
  4e89ac:	eef57ac0 	fcmpezs	s15
  4e89b0:	e2811001 	add	r1, r1, #1	; 0x1
  4e89b4:	eef1fa10 	fmstat
  4e89b8:	4afffff4 	bmi	4e8990 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xc4>
  4e89bc:	e1510002 	cmp	r1, r2
  4e89c0:	1afffff9 	bne	4e89ac <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xe0>
  4e89c4:	eaffffe1 	b	4e8950 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4e89c8:	ee347a47 	fsubs	s14, s8, s14
  4e89cc:	e3a03000 	mov	r3, #0	; 0x0
  4e89d0:	ee257a87 	fmuls	s14, s11, s14
  4e89d4:	ee877a06 	fdivs	s14, s14, s12
  4e89d8:	ee747ae7 	fsubs	s15, s9, s15
  4e89dc:	ee777ac7 	fsubs	s15, s15, s14
  4e89e0:	ea000003 	b	4e89f4 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x128>
  4e89e4:	e2833001 	add	r3, r3, #1	; 0x1
  4e89e8:	caffffe8 	bgt	4e8990 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xc4>
  4e89ec:	e1530002 	cmp	r3, r2
  4e89f0:	0affffd6 	beq	4e8950 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4e89f4:	eef57ac0 	fcmpezs	s15
  4e89f8:	eef1fa10 	fmstat
  4e89fc:	4affffe3 	bmi	4e8990 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0xc4>
  4e8a00:	eafffff7 	b	4e89e4 <_ZN10Helicopter15isPointInB2PolyEPK6b2Vec2iRS1_+0x118>
