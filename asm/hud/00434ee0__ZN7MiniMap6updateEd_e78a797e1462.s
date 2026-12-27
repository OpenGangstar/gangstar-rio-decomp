/* _ZN7MiniMap6updateEd
 * MiniMap::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11972
 * Address: 0x00434ee0  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 11972
 * Status: analysis listing
 */

00434ee0 <_ZN7MiniMap6updateEd>:
  434ee0:	e92d4030 	push	{r4, r5, lr}
  434ee4:	ed2d8b02 	vstmdb	sp!, {d8}
  434ee8:	ec432b18 	vmov	d8, r2, r3
  434eec:	e5903084 	ldr	r3, [r0, #132]
  434ef0:	e24dd014 	sub	sp, sp, #20	; 0x14
  434ef4:	e1a04000 	mov	r4, r0
  434ef8:	e3530000 	cmp	r3, #0	; 0x0
  434efc:	0a000002 	beq	434f0c <_ZN7MiniMap6updateEd+0x2c>
  434f00:	e5902024 	ldr	r2, [r0, #36]
  434f04:	e3120001 	tst	r2, #1	; 0x1
  434f08:	1a000002 	bne	434f18 <_ZN7MiniMap6updateEd+0x38>
  434f0c:	e28dd014 	add	sp, sp, #20	; 0x14
  434f10:	ecbd8b02 	vldmia	sp!, {d8}
  434f14:	e8bd8030 	pop	{r4, r5, pc}
  434f18:	e1a00003 	mov	r0, r3
  434f1c:	e5933000 	ldr	r3, [r3]
  434f20:	e1a0e00f 	mov	lr, pc
  434f24:	e593f0a0 	ldr	pc, [r3, #160]
  434f28:	ed946a28 	flds	s12, [r4, #160]
  434f2c:	edd47a2b 	flds	s15, [r4, #172]
  434f30:	ed947a2a 	flds	s14, [r4, #168]
  434f34:	ee775ac7 	fsubs	s11, s15, s14
  434f38:	ee060a90 	fmsr	s13, r0
  434f3c:	eef46ac6 	fcmpes	s13, s12
  434f40:	eef1fa10 	fmstat
  434f44:	8a000032 	bhi	435014 <_ZN7MiniMap6updateEd+0x134>
  434f48:	eef07a47 	fcpys	s15, s14
  434f4c:	edd46a23 	flds	s13, [r4, #140]
  434f50:	ee376ae6 	fsubs	s12, s15, s13
  434f54:	ed9f4b37 	vldr	d4, [pc, #220]	; 435038 <_ZN7MiniMap6updateEd+0x158>
  434f58:	eec65a25 	fdivs	s11, s12, s11
  434f5c:	ee283b04 	fmuld	d3, d8, d4
  434f60:	ed9f4b36 	vldr	d4, [pc, #216]	; 435040 <_ZN7MiniMap6updateEd+0x160>
  434f64:	ee234b04 	fmuld	d4, d3, d4
  434f68:	eeb77bc4 	fcvtsd	s14, d4
  434f6c:	eef05ae5 	fabss	s11, s11
  434f70:	eef45ac7 	fcmpes	s11, s14
  434f74:	eef1fa10 	fmstat
  434f78:	ddc47a23 	fstsle	s15, [r4, #140]
  434f7c:	ca00001e 	bgt	434ffc <_ZN7MiniMap6updateEd+0x11c>
  434f80:	e5b4507c 	ldr	r5, [r4, #124]!
  434f84:	e1540005 	cmp	r4, r5
  434f88:	0a000005 	beq	434fa4 <_ZN7MiniMap6updateEd+0xc4>
  434f8c:	e5d5301c 	ldrb	r3, [r5, #28]
  434f90:	e3530000 	cmp	r3, #0	; 0x0
  434f94:	1a000012 	bne	434fe4 <_ZN7MiniMap6updateEd+0x104>
  434f98:	e5955000 	ldr	r5, [r5]
  434f9c:	e1540005 	cmp	r4, r5
  434fa0:	1afffff9 	bne	434f8c <_ZN7MiniMap6updateEd+0xac>
  434fa4:	ebfff0c6 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  434fa8:	e59f3098 	ldr	r3, [pc, #152]	; 435048 <_ZN7MiniMap6updateEd+0x168>
  434fac:	e28d4004 	add	r4, sp, #4	; 0x4
  434fb0:	e79f3003 	ldr	r3, [pc, r3]
  434fb4:	e5933000 	ldr	r3, [r3]
  434fb8:	e1a01003 	mov	r1, r3
  434fbc:	e5933000 	ldr	r3, [r3]
  434fc0:	e1a05000 	mov	r5, r0
  434fc4:	e1a00004 	mov	r0, r4
  434fc8:	e1a0e00f 	mov	lr, pc
  434fcc:	e593f06c 	ldr	pc, [r3, #108]
  434fd0:	e1a00005 	mov	r0, r5
  434fd4:	e1a01004 	mov	r1, r4
  434fd8:	e3a02000 	mov	r2, #0	; 0x0
  434fdc:	ebfff149 	bl	431508 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb>
  434fe0:	eaffffc9 	b	434f0c <_ZN7MiniMap6updateEd+0x2c>
  434fe4:	eef77bc8 	fcvtsd	s15, d8
  434fe8:	e5950018 	ldr	r0, [r5, #24]
  434fec:	ee171a90 	fmrs	r1, s15
  434ff0:	eb06c914 	bl	5e7448 <_ZN10AnimObject11UpdateFrameEf>
  434ff4:	e5955000 	ldr	r5, [r5]
  434ff8:	eaffffe7 	b	434f9c <_ZN7MiniMap6updateEd+0xbc>
  434ffc:	eeb56ac0 	fcmpezs	s12
  435000:	eef1fa10 	fmstat
  435004:	deb17a47 	fnegsle	s14, s14
  435008:	ee377a26 	fadds	s14, s14, s13
  43500c:	ed847a23 	fsts	s14, [r4, #140]
  435010:	eaffffda 	b	434f80 <_ZN7MiniMap6updateEd+0xa0>
  435014:	ed945a29 	flds	s10, [r4, #164]
  435018:	eef46ac5 	fcmpes	s13, s10
  43501c:	eef1fa10 	fmstat
  435020:	5affffc9 	bpl	434f4c <_ZN7MiniMap6updateEd+0x6c>
  435024:	ee355a46 	fsubs	s10, s10, s12
  435028:	ee766ac6 	fsubs	s13, s13, s12
  43502c:	eec67a85 	fdivs	s15, s13, s10
  435030:	ee057aa7 	fmacs	s14, s11, s15
  435034:	eaffffc3 	b	434f48 <_ZN7MiniMap6updateEd+0x68>
  435038:	20000000 	.word	0x20000000
  43503c:	3fd33333 	.word	0x3fd33333
  435040:	e0000000 	.word	0xe0000000
  435044:	3f50624d 	.word	0x3f50624d
  435048:	00a53c3c 	.word	0x00a53c3c
