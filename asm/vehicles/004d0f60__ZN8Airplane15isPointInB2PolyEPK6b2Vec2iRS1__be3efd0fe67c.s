/* _ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_
 * Airplane::isPointInB2Poly(b2Vec2 const*, int, b2Vec2 const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34253
 * Address: 0x004d0f60  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 34253
 * Status: analysis listing
 */

004d0f60 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_>:
  4d0f60:	e3520000 	cmp	r2, #0	; 0x0
  4d0f64:	edd14a05 	flds	s9, [r1, #20]
  4d0f68:	ed917a00 	flds	s14, [r1]
  4d0f6c:	edd17a01 	flds	s15, [r1, #4]
  4d0f70:	ed916a02 	flds	s12, [r1, #8]
  4d0f74:	edd15a03 	flds	s11, [r1, #12]
  4d0f78:	ed914a04 	flds	s8, [r1, #16]
  4d0f7c:	da000018 	ble	4d0fe4 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4d0f80:	ed935a00 	flds	s10, [r3]
  4d0f84:	ee755ae7 	fsubs	s11, s11, s15
  4d0f88:	edd36a01 	flds	s13, [r3, #4]
  4d0f8c:	ee355a47 	fsubs	s10, s10, s14
  4d0f90:	ee255a25 	fmuls	s10, s10, s11
  4d0f94:	ee366a47 	fsubs	s12, s12, s14
  4d0f98:	ee855a06 	fdivs	s10, s10, s12
  4d0f9c:	ee766ae7 	fsubs	s13, s13, s15
  4d0fa0:	ee766ac5 	fsubs	s13, s13, s10
  4d0fa4:	eef56ac0 	fcmpezs	s13
  4d0fa8:	eef1fa10 	fmstat
  4d0fac:	eef56a40 	fcmpzs	s13
  4d0fb0:	53a01000 	movpl	r1, #0	; 0x0
  4d0fb4:	43a01001 	movmi	r1, #1	; 0x1
  4d0fb8:	d3a03000 	movle	r3, #0	; 0x0
  4d0fbc:	c3a03001 	movgt	r3, #1	; 0x1
  4d0fc0:	eef1fa10 	fmstat
  4d0fc4:	0a000006 	beq	4d0fe4 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4d0fc8:	e3510000 	cmp	r1, #0	; 0x0
  4d0fcc:	1a000006 	bne	4d0fec <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x8c>
  4d0fd0:	e3530000 	cmp	r3, #0	; 0x0
  4d0fd4:	1a000014 	bne	4d102c <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xcc>
  4d0fd8:	e2833001 	add	r3, r3, #1	; 0x1
  4d0fdc:	e1530002 	cmp	r3, r2
  4d0fe0:	1afffffc 	bne	4d0fd8 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x78>
  4d0fe4:	e3a00001 	mov	r0, #1	; 0x1
  4d0fe8:	e12fff1e 	bx	lr
  4d0fec:	e3530000 	cmp	r3, #0	; 0x0
  4d0ff0:	1a000019 	bne	4d105c <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xfc>
  4d0ff4:	ee347a47 	fsubs	s14, s8, s14
  4d0ff8:	ee257a87 	fmuls	s14, s11, s14
  4d0ffc:	ee877a06 	fdivs	s14, s14, s12
  4d1000:	ee747ae7 	fsubs	s15, s9, s15
  4d1004:	ee777ac7 	fsubs	s15, s15, s14
  4d1008:	ea000001 	b	4d1014 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xb4>
  4d100c:	e1530002 	cmp	r3, r2
  4d1010:	0afffff3 	beq	4d0fe4 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4d1014:	eef57ac0 	fcmpezs	s15
  4d1018:	e2833001 	add	r3, r3, #1	; 0x1
  4d101c:	eef1fa10 	fmstat
  4d1020:	dafffff9 	ble	4d100c <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xac>
  4d1024:	e3a00000 	mov	r0, #0	; 0x0
  4d1028:	e12fff1e 	bx	lr
  4d102c:	ee347a47 	fsubs	s14, s8, s14
  4d1030:	ee257a87 	fmuls	s14, s11, s14
  4d1034:	ee877a06 	fdivs	s14, s14, s12
  4d1038:	ee747ae7 	fsubs	s15, s9, s15
  4d103c:	ee777ac7 	fsubs	s15, s15, s14
  4d1040:	eef57ac0 	fcmpezs	s15
  4d1044:	e2811001 	add	r1, r1, #1	; 0x1
  4d1048:	eef1fa10 	fmstat
  4d104c:	4afffff4 	bmi	4d1024 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xc4>
  4d1050:	e1510002 	cmp	r1, r2
  4d1054:	1afffff9 	bne	4d1040 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xe0>
  4d1058:	eaffffe1 	b	4d0fe4 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4d105c:	ee347a47 	fsubs	s14, s8, s14
  4d1060:	e3a03000 	mov	r3, #0	; 0x0
  4d1064:	ee257a87 	fmuls	s14, s11, s14
  4d1068:	ee877a06 	fdivs	s14, s14, s12
  4d106c:	ee747ae7 	fsubs	s15, s9, s15
  4d1070:	ee777ac7 	fsubs	s15, s15, s14
  4d1074:	ea000003 	b	4d1088 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x128>
  4d1078:	e2833001 	add	r3, r3, #1	; 0x1
  4d107c:	caffffe8 	bgt	4d1024 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xc4>
  4d1080:	e1530002 	cmp	r3, r2
  4d1084:	0affffd6 	beq	4d0fe4 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x84>
  4d1088:	eef57ac0 	fcmpezs	s15
  4d108c:	eef1fa10 	fmstat
  4d1090:	4affffe3 	bmi	4d1024 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0xc4>
  4d1094:	eafffff7 	b	4d1078 <_ZN8Airplane15isPointInB2PolyEPK6b2Vec2iRS1_+0x118>
