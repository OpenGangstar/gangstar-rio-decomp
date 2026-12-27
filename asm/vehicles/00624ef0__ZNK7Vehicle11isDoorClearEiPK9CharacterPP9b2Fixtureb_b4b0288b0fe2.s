/* _ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb
 * Vehicle::isDoorClear(int, Character const*, b2Fixture**, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25379
 * Address: 0x00624ef0  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 25379
 * Status: analysis listing
 */

00624ef0 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb>:
  624ef0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  624ef4:	ed2d8b02 	vstmdb	sp!, {d8}
  624ef8:	e2515000 	subs	r5, r1, #0	; 0x0
  624efc:	e24dd094 	sub	sp, sp, #148	; 0x94
  624f00:	e1a04000 	mov	r4, r0
  624f04:	e1a07002 	mov	r7, r2
  624f08:	e1a06003 	mov	r6, r3
  624f0c:	e5dd80c0 	ldrb	r8, [sp, #192]
  624f10:	ba000002 	blt	624f20 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x30>
  624f14:	e59037d4 	ldr	r3, [r0, #2004]
  624f18:	e1550003 	cmp	r5, r3
  624f1c:	ba000003 	blt	624f30 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x40>
  624f20:	e3a00000 	mov	r0, #0	; 0x0
  624f24:	e28dd094 	add	sp, sp, #148	; 0x94
  624f28:	ecbd8b02 	vldmia	sp!, {d8}
  624f2c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  624f30:	e5903000 	ldr	r3, [r0]
  624f34:	e1a01004 	mov	r1, r4
  624f38:	e28d0080 	add	r0, sp, #128	; 0x80
  624f3c:	ed9f8a7e 	flds	s16, [pc, #504]
  624f40:	e1a0e00f 	mov	lr, pc
  624f44:	e593f06c 	ldr	pc, [r3, #108]
  624f48:	eddd7a20 	flds	s15, [sp, #128]
  624f4c:	ee777a88 	fadds	s15, s15, s16
  624f50:	e59437e8 	ldr	r3, [r4, #2024]
  624f54:	eddf8a79 	flds	s17, [pc, #484]
  624f58:	ed9d7a21 	flds	s14, [sp, #132]
  624f5c:	e3a0202c 	mov	r2, #44	; 0x2c
  624f60:	e0253592 	mla	r5, r2, r5, r3
  624f64:	edcd7a1d 	fsts	s15, [sp, #116]
  624f68:	ee377a08 	fadds	s14, s14, s16
  624f6c:	eddd7a22 	flds	s15, [sp, #136]
  624f70:	ee777aa8 	fadds	s15, s15, s17
  624f74:	ed8d7a1e 	fsts	s14, [sp, #120]
  624f78:	edcd7a1f 	fsts	s15, [sp, #124]
  624f7c:	e595a01c 	ldr	sl, [r5, #28]
  624f80:	e35a0000 	cmp	sl, #0	; 0x0
  624f84:	0affffe5 	beq	624f20 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x30>
  624f88:	e28d0068 	add	r0, sp, #104	; 0x68
  624f8c:	e1a0100a 	mov	r1, sl
  624f90:	eb01ce52 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  624f94:	ed9d7a1b 	flds	s14, [sp, #108]
  624f98:	eddd7a21 	flds	s15, [sp, #132]
  624f9c:	ee777a67 	fsubs	s15, s14, s15
  624fa0:	eddd6a1c 	flds	s13, [sp, #112]
  624fa4:	ed9d7a22 	flds	s14, [sp, #136]
  624fa8:	e3a05000 	mov	r5, #0	; 0x0
  624fac:	e1a00004 	mov	r0, r4
  624fb0:	e28d1074 	add	r1, sp, #116	; 0x74
  624fb4:	e28d205c 	add	r2, sp, #92	; 0x5c
  624fb8:	e1a03005 	mov	r3, r5
  624fbc:	e58d5000 	str	r5, [sp]
  624fc0:	e58d5004 	str	r5, [sp, #4]
  624fc4:	e3a09001 	mov	r9, #1	; 0x1
  624fc8:	e58d500c 	str	r5, [sp, #12]
  624fcc:	e58d9008 	str	r9, [sp, #8]
  624fd0:	e58d5010 	str	r5, [sp, #16]
  624fd4:	e58d6014 	str	r6, [sp, #20]
  624fd8:	ee367ac7 	fsubs	s14, s13, s14
  624fdc:	edcd7a18 	fsts	s15, [sp, #96]
  624fe0:	eddd6a1a 	flds	s13, [sp, #104]
  624fe4:	eddd7a20 	flds	s15, [sp, #128]
  624fe8:	e58d5018 	str	r5, [sp, #24]
  624fec:	ee767ae7 	fsubs	s15, s13, s15
  624ff0:	ed8d7a19 	fsts	s14, [sp, #100]
  624ff4:	edcd7a17 	fsts	s15, [sp, #92]
  624ff8:	ebf69e75 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  624ffc:	e1580005 	cmp	r8, r5
  625000:	e1a0b000 	mov	fp, r0
  625004:	1a00000e 	bne	625044 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x154>
  625008:	e3a00001 	mov	r0, #1	; 0x1
  62500c:	e5963000 	ldr	r3, [r6]
  625010:	e3530000 	cmp	r3, #0	; 0x0
  625014:	0a000045 	beq	625130 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x240>
  625018:	e5934020 	ldr	r4, [r3, #32]
  62501c:	e3540000 	cmp	r4, #0	; 0x0
  625020:	0affffbe 	beq	624f20 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x30>
  625024:	e1a00007 	mov	r0, r7
  625028:	e5973000 	ldr	r3, [r7]
  62502c:	e1a0e00f 	mov	lr, pc
  625030:	e593f08c 	ldr	pc, [r3, #140]
  625034:	e1540000 	cmp	r4, r0
  625038:	13a00000 	movne	r0, #0	; 0x0
  62503c:	03a00001 	moveq	r0, #1	; 0x1
  625040:	eaffffb7 	b	624f24 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x34>
  625044:	e1500005 	cmp	r0, r5
  625048:	0affffee 	beq	625008 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x118>
  62504c:	e58d508c 	str	r5, [sp, #140]
  625050:	e28d0050 	add	r0, sp, #80	; 0x50
  625054:	e5973000 	ldr	r3, [r7]
  625058:	e1a01007 	mov	r1, r7
  62505c:	e1a0e00f 	mov	lr, pc
  625060:	e593f06c 	ldr	pc, [r3, #108]
  625064:	eddd7a14 	flds	s15, [sp, #80]
  625068:	ee777a88 	fadds	s15, s15, s16
  62506c:	ed9d7a15 	flds	s14, [sp, #84]
  625070:	e1a0100a 	mov	r1, sl
  625074:	e28d0038 	add	r0, sp, #56	; 0x38
  625078:	ee378a08 	fadds	s16, s14, s16
  62507c:	edcd7a11 	fsts	s15, [sp, #68]
  625080:	eddd7a16 	flds	s15, [sp, #88]
  625084:	ee778aa8 	fadds	s17, s15, s17
  625088:	ed8d8a12 	fsts	s16, [sp, #72]
  62508c:	edcd8a13 	fsts	s17, [sp, #76]
  625090:	eb01ce12 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  625094:	e28d002c 	add	r0, sp, #44	; 0x2c
  625098:	e1a01007 	mov	r1, r7
  62509c:	e5973000 	ldr	r3, [r7]
  6250a0:	e1a0e00f 	mov	lr, pc
  6250a4:	e593f06c 	ldr	pc, [r3, #108]
  6250a8:	ed9d7a0e 	flds	s14, [sp, #56]
  6250ac:	eddd7a0b 	flds	s15, [sp, #44]
  6250b0:	ee777a67 	fsubs	s15, s14, s15
  6250b4:	eddd6a0f 	flds	s13, [sp, #60]
  6250b8:	ed9d7a0c 	flds	s14, [sp, #48]
  6250bc:	e1a00004 	mov	r0, r4
  6250c0:	e1a03005 	mov	r3, r5
  6250c4:	e28d1044 	add	r1, sp, #68	; 0x44
  6250c8:	e28d2020 	add	r2, sp, #32	; 0x20
  6250cc:	e28dc08c 	add	ip, sp, #140	; 0x8c
  6250d0:	e58d9008 	str	r9, [sp, #8]
  6250d4:	e58dc014 	str	ip, [sp, #20]
  6250d8:	e88d0220 	stm	sp, {r5, r9}
  6250dc:	e58d500c 	str	r5, [sp, #12]
  6250e0:	e58d5010 	str	r5, [sp, #16]
  6250e4:	ee367ac7 	fsubs	s14, s13, s14
  6250e8:	edcd7a08 	fsts	s15, [sp, #32]
  6250ec:	eddd6a10 	flds	s13, [sp, #64]
  6250f0:	eddd7a0d 	flds	s15, [sp, #52]
  6250f4:	e58d5018 	str	r5, [sp, #24]
  6250f8:	ee767ae7 	fsubs	s15, s13, s15
  6250fc:	ed8d7a09 	fsts	s14, [sp, #36]
  625100:	edcd7a0a 	fsts	s15, [sp, #40]
  625104:	ebf69e32 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  625108:	e3500000 	cmp	r0, #0	; 0x0
  62510c:	1affffbe 	bne	62500c <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x11c>
  625110:	e59d308c 	ldr	r3, [sp, #140]
  625114:	e1530005 	cmp	r3, r5
  625118:	0affffbb 	beq	62500c <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x11c>
  62511c:	e5933020 	ldr	r3, [r3, #32]
  625120:	e5933000 	ldr	r3, [r3]
  625124:	e1530005 	cmp	r3, r5
  625128:	0affffb7 	beq	62500c <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x11c>
  62512c:	eaffffb5 	b	625008 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x118>
  625130:	e35b0000 	cmp	fp, #0	; 0x0
  625134:	1affff7a 	bne	624f24 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x34>
  625138:	eaffff78 	b	624f20 <_ZNK7Vehicle11isDoorClearEiPK9CharacterPP9b2Fixtureb+0x30>
  62513c:	00000000 	.word	0x00000000
  625140:	42480000 	.word	0x42480000
