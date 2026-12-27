/* _ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi
 * RayCastCallback::ReportFixture(b2Fixture*, b2Vec2 const&, b2Vec2 const&, float, b2RayCastInput const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35435
 * Address: 0x003d4eec  Size: 0x350
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:RayCastCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35435
 * Status: analysis listing
 */

003d4eec <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi>:
  3d4eec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d4ef0:	ed2d8b02 	vstmdb	sp!, {d8}
  3d4ef4:	e1a09003 	mov	r9, r3
  3d4ef8:	e5913020 	ldr	r3, [r1, #32]
  3d4efc:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  3d4f00:	e1a04001 	mov	r4, r1
  3d4f04:	e1a05000 	mov	r5, r0
  3d4f08:	e1a06002 	mov	r6, r2
  3d4f0c:	ed9d8a22 	flds	s16, [sp, #136]
  3d4f10:	e59370a4 	ldr	r7, [r3, #164]
  3d4f14:	e3570000 	cmp	r7, #0	; 0x0
  3d4f18:	0a000014 	beq	3d4f70 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x84>
  3d4f1c:	e5978000 	ldr	r8, [r7]
  3d4f20:	e5903004 	ldr	r3, [r0, #4]
  3d4f24:	e1580003 	cmp	r8, r3
  3d4f28:	0a00001f 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d4f2c:	e593204c 	ldr	r2, [r3, #76]
  3d4f30:	e3a0a002 	mov	sl, #2	; 0x2
  3d4f34:	e3a0b000 	mov	fp, #0	; 0x0
  3d4f38:	e1c201d8 	ldrd	r0, [r2, #24]
  3d4f3c:	e1cd00f0 	strd	r0, [sp]
  3d4f40:	e000000a 	and	r0, r0, sl
  3d4f44:	e001100b 	and	r1, r1, fp
  3d4f48:	e1902001 	orrs	r2, r0, r1
  3d4f4c:	0a000007 	beq	3d4f70 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x84>
  3d4f50:	e3580000 	cmp	r8, #0	; 0x0
  3d4f54:	0a000005 	beq	3d4f70 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x84>
  3d4f58:	e1a00003 	mov	r0, r3
  3d4f5c:	e5933000 	ldr	r3, [r3]
  3d4f60:	e1a0e00f 	mov	lr, pc
  3d4f64:	e593f140 	ldr	pc, [r3, #320]
  3d4f68:	e1580000 	cmp	r8, r0
  3d4f6c:	0a00000e 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d4f70:	e5d53014 	ldrb	r3, [r5, #20]
  3d4f74:	e3530000 	cmp	r3, #0	; 0x0
  3d4f78:	0a000010 	beq	3d4fc0 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xd4>
  3d4f7c:	e3570000 	cmp	r7, #0	; 0x0
  3d4f80:	0a00000e 	beq	3d4fc0 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xd4>
  3d4f84:	e5973000 	ldr	r3, [r7]
  3d4f88:	e3530000 	cmp	r3, #0	; 0x0
  3d4f8c:	0a00000b 	beq	3d4fc0 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xd4>
  3d4f90:	e593204c 	ldr	r2, [r3, #76]
  3d4f94:	e5d22020 	ldrb	r2, [r2, #32]
  3d4f98:	e3520000 	cmp	r2, #0	; 0x0
  3d4f9c:	0a000007 	beq	3d4fc0 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xd4>
  3d4fa0:	e593309c 	ldr	r3, [r3, #156]
  3d4fa4:	e3530000 	cmp	r3, #0	; 0x0
  3d4fa8:	0a000004 	beq	3d4fc0 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xd4>
  3d4fac:	eebf8a00 	fconsts	s16, #240
  3d4fb0:	ee180a10 	fmrs	r0, s16
  3d4fb4:	e28dd05c 	add	sp, sp, #92	; 0x5c
  3d4fb8:	ecbd8b02 	vldmia	sp!, {d8}
  3d4fbc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d4fc0:	e1d433b4 	ldrh	r3, [r4, #52]
  3d4fc4:	e3530000 	cmp	r3, #0	; 0x0
  3d4fc8:	1a000002 	bne	3d4fd8 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xec>
  3d4fcc:	e1d433b6 	ldrh	r3, [r4, #54]
  3d4fd0:	e3530000 	cmp	r3, #0	; 0x0
  3d4fd4:	0afffff4 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d4fd8:	e5d4303a 	ldrb	r3, [r4, #58]
  3d4fdc:	e3530000 	cmp	r3, #0	; 0x0
  3d4fe0:	1a000081 	bne	3d51ec <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x300>
  3d4fe4:	e5d53015 	ldrb	r3, [r5, #21]
  3d4fe8:	e3530000 	cmp	r3, #0	; 0x0
  3d4fec:	0a000005 	beq	3d5008 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x11c>
  3d4ff0:	e5973010 	ldr	r3, [r7, #16]
  3d4ff4:	e3530000 	cmp	r3, #0	; 0x0
  3d4ff8:	0a000002 	beq	3d5008 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x11c>
  3d4ffc:	e1d330f0 	ldrsh	r3, [r3]
  3d5000:	e3530002 	cmp	r3, #2	; 0x2
  3d5004:	0affffe8 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d5008:	e1a03006 	mov	r3, r6
  3d500c:	e28d0050 	add	r0, sp, #80	; 0x50
  3d5010:	e5941020 	ldr	r1, [r4, #32]
  3d5014:	e5942024 	ldr	r2, [r4, #36]
  3d5018:	eb1654a5 	bl	96a2b4 <_ZNK6b2Body17GetZSpanFromPointEP7b2ShapeRK6b2Vec2>
  3d501c:	edd57a06 	flds	s15, [r5, #24]
  3d5020:	ed957a07 	flds	s14, [r5, #28]
  3d5024:	ee377a67 	fsubs	s14, s14, s15
  3d5028:	ee477a08 	fmacs	s15, s14, s16
  3d502c:	ed9d7a14 	flds	s14, [sp, #80]
  3d5030:	eeb47ae7 	fcmpes	s14, s15
  3d5034:	eef1fa10 	fmstat
  3d5038:	ca000003 	bgt	3d504c <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x160>
  3d503c:	ed9d7a15 	flds	s14, [sp, #84]
  3d5040:	eeb47ae7 	fcmpes	s14, s15
  3d5044:	eef1fa10 	fmstat
  3d5048:	5a00005f 	bpl	3d51cc <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x2e0>
  3d504c:	e5943024 	ldr	r3, [r4, #36]
  3d5050:	e5932004 	ldr	r2, [r3, #4]
  3d5054:	e3520000 	cmp	r2, #0	; 0x0
  3d5058:	1affffd3 	bne	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d505c:	e5942020 	ldr	r2, [r4, #32]
  3d5060:	edd34a04 	flds	s9, [r3, #16]
  3d5064:	edd27a07 	flds	s15, [r2, #28]
  3d5068:	ee247aa7 	fmuls	s14, s9, s15
  3d506c:	edd27a08 	flds	s15, [r2, #32]
  3d5070:	ed935a03 	flds	s10, [r3, #12]
  3d5074:	ed923a05 	flds	s6, [r2, #20]
  3d5078:	edd22a06 	flds	s5, [r2, #24]
  3d507c:	e59d008c 	ldr	r0, [sp, #140]
  3d5080:	edd05a04 	flds	s11, [r0, #16]
  3d5084:	ed906a05 	flds	s12, [r0, #20]
  3d5088:	ed924a04 	flds	s8, [r2, #16]
  3d508c:	edd23a03 	flds	s7, [r2, #12]
  3d5090:	eddf6a68 	flds	s13, [pc, #416]
  3d5094:	edcd6a0b 	fsts	s13, [sp, #44]
  3d5098:	edcd6a09 	fsts	s13, [sp, #36]
  3d509c:	edcd6a0a 	fsts	s13, [sp, #40]
  3d50a0:	ee647aa7 	fmuls	s15, s9, s15
  3d50a4:	ee057a03 	fmacs	s14, s10, s6
  3d50a8:	ee457a22 	fmacs	s15, s10, s5
  3d50ac:	eef45ac6 	fcmpes	s11, s12
  3d50b0:	ee377a23 	fadds	s14, s14, s7
  3d50b4:	eef1fa10 	fmstat
  3d50b8:	ee777a84 	fadds	s15, s15, s8
  3d50bc:	da00004e 	ble	3d51fc <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x310>
  3d50c0:	edcd5a11 	fsts	s11, [sp, #68]
  3d50c4:	edd05a00 	flds	s11, [r0]
  3d50c8:	ed8d6a0e 	fsts	s12, [sp, #56]
  3d50cc:	edd06a01 	flds	s13, [r0, #4]
  3d50d0:	edcd5a0f 	fsts	s11, [sp, #60]
  3d50d4:	ed906a02 	flds	s12, [r0, #8]
  3d50d8:	edcd6a10 	fsts	s13, [sp, #64]
  3d50dc:	edd06a03 	flds	s13, [r0, #12]
  3d50e0:	ed8d6a0c 	fsts	s12, [sp, #48]
  3d50e4:	edcd6a0d 	fsts	s13, [sp, #52]
  3d50e8:	edd36a06 	flds	s13, [r3, #24]
  3d50ec:	ed8d7a09 	fsts	s14, [sp, #36]
  3d50f0:	edcd7a0a 	fsts	s15, [sp, #40]
  3d50f4:	edcd6a0b 	fsts	s13, [sp, #44]
  3d50f8:	e28d7018 	add	r7, sp, #24	; 0x18
  3d50fc:	e28d603c 	add	r6, sp, #60	; 0x3c
  3d5100:	e28d1030 	add	r1, sp, #48	; 0x30
  3d5104:	e1a02006 	mov	r2, r6
  3d5108:	e1a00007 	mov	r0, r7
  3d510c:	ed9f8a49 	flds	s16, [pc, #292]
  3d5110:	eb007dd6 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d5114:	e1a00007 	mov	r0, r7
  3d5118:	eb007dae 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d511c:	e1a01006 	mov	r1, r6
  3d5120:	e28d2024 	add	r2, sp, #36	; 0x24
  3d5124:	edd07a01 	flds	s15, [r0, #4]
  3d5128:	ee677a88 	fmuls	s15, s15, s16
  3d512c:	ed907a00 	flds	s14, [r0]
  3d5130:	edd08a02 	flds	s17, [r0, #8]
  3d5134:	e28d000c 	add	r0, sp, #12	; 0xc
  3d5138:	ee477a08 	fmacs	s15, s14, s16
  3d513c:	ee778aa8 	fadds	s17, s15, s17
  3d5140:	eb007dca 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d5144:	eddd6a03 	flds	s13, [sp, #12]
  3d5148:	eddd7a04 	flds	s15, [sp, #16]
  3d514c:	ed9d7a05 	flds	s14, [sp, #20]
  3d5150:	eef48a48 	fcmps	s17, s16
  3d5154:	eef1fa10 	fmstat
  3d5158:	0affff93 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d515c:	ee677a88 	fmuls	s15, s15, s16
  3d5160:	ee467a88 	fmacs	s15, s13, s16
  3d5164:	ee777a87 	fadds	s15, s15, s14
  3d5168:	eef47a48 	fcmps	s15, s16
  3d516c:	eef1fa10 	fmstat
  3d5170:	0affff8d 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d5174:	ee878aa8 	fdivs	s16, s15, s17
  3d5178:	e59d308c 	ldr	r3, [sp, #140]
  3d517c:	edd37a00 	flds	s15, [r3]
  3d5180:	ed937a01 	flds	s14, [r3, #4]
  3d5184:	edd36a02 	flds	s13, [r3, #8]
  3d5188:	ed936a03 	flds	s12, [r3, #12]
  3d518c:	e5943024 	ldr	r3, [r4, #36]
  3d5190:	e28d2048 	add	r2, sp, #72	; 0x48
  3d5194:	e5941020 	ldr	r1, [r4, #32]
  3d5198:	e1a00003 	mov	r0, r3
  3d519c:	e5933000 	ldr	r3, [r3]
  3d51a0:	e281100c 	add	r1, r1, #12	; 0xc
  3d51a4:	e593300c 	ldr	r3, [r3, #12]
  3d51a8:	ee366a47 	fsubs	s12, s12, s14
  3d51ac:	ee766ae7 	fsubs	s13, s13, s15
  3d51b0:	ee087a06 	fmacs	s14, s16, s12
  3d51b4:	ee487a26 	fmacs	s15, s16, s13
  3d51b8:	ed8d7a13 	fsts	s14, [sp, #76]
  3d51bc:	edcd7a12 	fsts	s15, [sp, #72]
  3d51c0:	e12fff33 	blx	r3
  3d51c4:	e3500000 	cmp	r0, #0	; 0x0
  3d51c8:	0affff77 	beq	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d51cc:	e5854008 	str	r4, [r5, #8]
  3d51d0:	e285300c 	add	r3, r5, #12	; 0xc
  3d51d4:	e8990003 	ldm	r9, {r0, r1}
  3d51d8:	e8830003 	stm	r3, {r0, r1}
  3d51dc:	ed858a08 	fsts	s16, [r5, #32]
  3d51e0:	e59d3090 	ldr	r3, [sp, #144]
  3d51e4:	e5853024 	str	r3, [r5, #36]
  3d51e8:	eaffff70 	b	3d4fb0 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc4>
  3d51ec:	e5973000 	ldr	r3, [r7]
  3d51f0:	e3530000 	cmp	r3, #0	; 0x0
  3d51f4:	1affff6c 	bne	3d4fac <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xc0>
  3d51f8:	eaffff79 	b	3d4fe4 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0xf8>
  3d51fc:	edcd5a0e 	fsts	s11, [sp, #56]
  3d5200:	edd05a00 	flds	s11, [r0]
  3d5204:	ed8d6a11 	fsts	s12, [sp, #68]
  3d5208:	edd06a01 	flds	s13, [r0, #4]
  3d520c:	edcd5a0c 	fsts	s11, [sp, #48]
  3d5210:	ed906a02 	flds	s12, [r0, #8]
  3d5214:	edcd6a0d 	fsts	s13, [sp, #52]
  3d5218:	edd06a03 	flds	s13, [r0, #12]
  3d521c:	ed8d6a0f 	fsts	s12, [sp, #60]
  3d5220:	edcd6a10 	fsts	s13, [sp, #64]
  3d5224:	edd36a05 	flds	s13, [r3, #20]
  3d5228:	ed8d7a09 	fsts	s14, [sp, #36]
  3d522c:	edcd7a0a 	fsts	s15, [sp, #40]
  3d5230:	edcd6a0b 	fsts	s13, [sp, #44]
  3d5234:	eaffffaf 	b	3d50f8 <_ZN15RayCastCallback13ReportFixtureEP9b2FixtureRK6b2Vec2S4_fRK14b2RayCastInputi+0x20c>
  3d5238:	00000000 	.word	0x00000000
