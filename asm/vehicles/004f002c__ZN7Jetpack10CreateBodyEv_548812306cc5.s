/* _ZN7Jetpack10CreateBodyEv
 * Jetpack::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26377
 * Address: 0x004f002c  Size: 0x554
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 26377
 * Status: analysis listing
 */

004f002c <_ZN7Jetpack10CreateBodyEv>:
  4f002c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f0030:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  4f0034:	e59f61a8 	ldr	r6, [pc, #424]	; 4f01e4 <_ZN7Jetpack10CreateBodyEv+0x1b8>
  4f0038:	e59f31a8 	ldr	r3, [pc, #424]	; 4f01e8 <_ZN7Jetpack10CreateBodyEv+0x1bc>
  4f003c:	e1a04000 	mov	r4, r0
  4f0040:	e08f6006 	add	r6, pc, r6
  4f0044:	e5900024 	ldr	r0, [r0, #36]
  4f0048:	e24dd0d8 	sub	sp, sp, #216	; 0xd8
  4f004c:	e7963003 	ldr	r3, [r6, r3]
  4f0050:	e3500000 	cmp	r0, #0	; 0x0
  4f0054:	e5935000 	ldr	r5, [r3]
  4f0058:	0a000024 	beq	4f00f0 <_ZN7Jetpack10CreateBodyEv+0xc4>
  4f005c:	e5903000 	ldr	r3, [r0]
  4f0060:	eddf7a72 	flds	s15, [pc, #456]
  4f0064:	e28d10c4 	add	r1, sp, #196	; 0xc4
  4f0068:	e59330a8 	ldr	r3, [r3, #168]
  4f006c:	edcd7a33 	fsts	s15, [sp, #204]
  4f0070:	edcd7a31 	fsts	s15, [sp, #196]
  4f0074:	edcd7a32 	fsts	s15, [sp, #200]
  4f0078:	e12fff33 	blx	r3
  4f007c:	e5940024 	ldr	r0, [r4, #36]
  4f0080:	e3500000 	cmp	r0, #0	; 0x0
  4f0084:	0a00011b 	beq	4f04f8 <_ZN7Jetpack10CreateBodyEv+0x4cc>
  4f0088:	eef77a00 	fconsts	s15, #112
  4f008c:	e5903000 	ldr	r3, [r0]
  4f0090:	e28d10b8 	add	r1, sp, #184	; 0xb8
  4f0094:	e5933098 	ldr	r3, [r3, #152]
  4f0098:	edcd7a30 	fsts	s15, [sp, #192]
  4f009c:	edcd7a2e 	fsts	s15, [sp, #184]
  4f00a0:	edcd7a2f 	fsts	s15, [sp, #188]
  4f00a4:	e12fff33 	blx	r3
  4f00a8:	e5940024 	ldr	r0, [r4, #36]
  4f00ac:	e3500000 	cmp	r0, #0	; 0x0
  4f00b0:	0a00011a 	beq	4f0520 <_ZN7Jetpack10CreateBodyEv+0x4f4>
  4f00b4:	e5903000 	ldr	r3, [r0]
  4f00b8:	eddf7a5c 	flds	s15, [pc, #368]
  4f00bc:	e28d1078 	add	r1, sp, #120	; 0x78
  4f00c0:	e59330a0 	ldr	r3, [r3, #160]
  4f00c4:	edcd7a20 	fsts	s15, [sp, #128]
  4f00c8:	edcd7a1e 	fsts	s15, [sp, #120]
  4f00cc:	edcd7a1f 	fsts	s15, [sp, #124]
  4f00d0:	eef77a00 	fconsts	s15, #112
  4f00d4:	edcd7a21 	fsts	s15, [sp, #132]
  4f00d8:	e12fff33 	blx	r3
  4f00dc:	e5940024 	ldr	r0, [r4, #36]
  4f00e0:	e3500000 	cmp	r0, #0	; 0x0
  4f00e4:	0a0000f9 	beq	4f04d0 <_ZN7Jetpack10CreateBodyEv+0x4a4>
  4f00e8:	e3a01001 	mov	r1, #1	; 0x1
  4f00ec:	eb06a303 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4f00f0:	e594309c 	ldr	r3, [r4, #156]
  4f00f4:	e3a07001 	mov	r7, #1	; 0x1
  4f00f8:	e3a08000 	mov	r8, #0	; 0x0
  4f00fc:	e3530000 	cmp	r3, #0	; 0x0
  4f0100:	059430dc 	ldreq	r3, [r4, #220]
  4f0104:	e1a00003 	mov	r0, r3
  4f0108:	e5933000 	ldr	r3, [r3]
  4f010c:	e1a0e00f 	mov	lr, pc
  4f0110:	e593f044 	ldr	pc, [r3, #68]
  4f0114:	ed9f7a43 	flds	s14, [pc, #268]
  4f0118:	e1a0100d 	mov	r1, sp
  4f011c:	e3a03002 	mov	r3, #2	; 0x2
  4f0120:	edd06a02 	flds	s13, [r0, #8]
  4f0124:	edd07a05 	flds	s15, [r0, #20]
  4f0128:	eec69a87 	fdivs	s19, s13, s14
  4f012c:	ed90ba00 	flds	s22, [r0]
  4f0130:	edd08a01 	flds	s17, [r0, #4]
  4f0134:	edd0aa03 	flds	s21, [r0, #12]
  4f0138:	ed908a04 	flds	s16, [r0, #16]
  4f013c:	e1a00005 	mov	r0, r5
  4f0140:	e58d3000 	str	r3, [sp]
  4f0144:	e58d802c 	str	r8, [sp, #44]
  4f0148:	e5cd7024 	strb	r7, [sp, #36]
  4f014c:	e5cd7025 	strb	r7, [sp, #37]
  4f0150:	e5cd8026 	strb	r8, [sp, #38]
  4f0154:	e5cd7028 	strb	r7, [sp, #40]
  4f0158:	e5cd7027 	strb	r7, [sp, #39]
  4f015c:	ee87aa87 	fdivs	s20, s15, s14
  4f0160:	eddf7a32 	flds	s15, [pc, #200]
  4f0164:	edcd7a08 	fsts	s15, [sp, #32]
  4f0168:	edcd7a01 	fsts	s15, [sp, #4]
  4f016c:	edcd7a02 	fsts	s15, [sp, #8]
  4f0170:	edcd7a03 	fsts	s15, [sp, #12]
  4f0174:	edcd7a04 	fsts	s15, [sp, #16]
  4f0178:	edcd7a05 	fsts	s15, [sp, #20]
  4f017c:	edcd7a06 	fsts	s15, [sp, #24]
  4f0180:	edcd7a07 	fsts	s15, [sp, #28]
  4f0184:	edcd9a0d 	fsts	s19, [sp, #52]
  4f0188:	eef77a00 	fconsts	s15, #112
  4f018c:	ed8daa0e 	fsts	s20, [sp, #56]
  4f0190:	edcd7a0c 	fsts	s15, [sp, #48]
  4f0194:	eb11eed8 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4f0198:	e59f104c 	ldr	r1, [pc, #76]	; 4f01ec <_ZN7Jetpack10CreateBodyEv+0x1c0>
  4f019c:	e30025d3 	movw	r2, #1491	; 0x5d3
  4f01a0:	e1a03007 	mov	r3, r7
  4f01a4:	e08f1001 	add	r1, pc, r1
  4f01a8:	e5840184 	str	r0, [r4, #388]
  4f01ac:	e58080a4 	str	r8, [r0, #164]
  4f01b0:	e3a000a0 	mov	r0, #160	; 0xa0
  4f01b4:	ebfa703c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f01b8:	e59412dc 	ldr	r1, [r4, #732]
  4f01bc:	e1a03007 	mov	r3, r7
  4f01c0:	e5942184 	ldr	r2, [r4, #388]
  4f01c4:	e0811007 	add	r1, r1, r7
  4f01c8:	e1a05000 	mov	r5, r0
  4f01cc:	ebfb9a5c 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  4f01d0:	e59432dc 	ldr	r3, [r4, #732]
  4f01d4:	e584502c 	str	r5, [r4, #44]
  4f01d8:	e1530008 	cmp	r3, r8
  4f01dc:	ca000015 	bgt	4f0238 <_ZN7Jetpack10CreateBodyEv+0x20c>
  4f01e0:	ea00001c 	b	4f0258 <_ZN7Jetpack10CreateBodyEv+0x22c>
  4f01e4:	00995464 	.word	0x00995464
  4f01e8:	0000192c 	.word	0x0000192c
  4f01ec:	008538f0 	.word	0x008538f0
  4f01f0:	000026a0 	.word	0x000026a0
  4f01f4:	0000084c 	.word	0x0000084c
  4f01f8:	00853660 	.word	0x00853660
  4f01fc:	008398b4 	.word	0x008398b4
  4f0200:	0085459c 	.word	0x0085459c
  4f0204:	008398e8 	.word	0x008398e8
  4f0208:	0083988c 	.word	0x0083988c
  4f020c:	00854574 	.word	0x00854574
  4f0210:	008398c0 	.word	0x008398c0
  4f0214:	00839864 	.word	0x00839864
  4f0218:	0085454c 	.word	0x0085454c
  4f021c:	00839898 	.word	0x00839898
  4f0220:	0085353c 	.word	0x0085353c
  4f0224:	3e4ccccd 	.word	0x3e4ccccd
  4f0228:	42c80000 	.word	0x42c80000
  4f022c:	3c8efa35 	.word	0x3c8efa35
  4f0230:	00000000 	.word	0x00000000
  4f0234:	e594502c 	ldr	r5, [r4, #44]
  4f0238:	e1a01008 	mov	r1, r8
  4f023c:	e3a02001 	mov	r2, #1	; 0x1
  4f0240:	e1a00005 	mov	r0, r5
  4f0244:	e0888002 	add	r8, r8, r2
  4f0248:	ebfbc39a 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  4f024c:	e59432dc 	ldr	r3, [r4, #732]
  4f0250:	e1530008 	cmp	r3, r8
  4f0254:	cafffff6 	bgt	4f0234 <_ZN7Jetpack10CreateBodyEv+0x208>
  4f0258:	ed1f7a0e 	flds	s14, [pc, #-56]
  4f025c:	eec87a07 	fdivs	s15, s16, s14
  4f0260:	e51f1078 	ldr	r1, [pc, #-120]	; 4f01f0 <_ZN7Jetpack10CreateBodyEv+0x1c4>
  4f0264:	e3e00000 	mvn	r0, #0	; 0x0
  4f0268:	e51f207c 	ldr	r2, [pc, #-124]	; 4f01f4 <_ZN7Jetpack10CreateBodyEv+0x1c8>
  4f026c:	e3a05000 	mov	r5, #0	; 0x0
  4f0270:	ed5f6a15 	flds	s13, [pc, #-84]
  4f0274:	e7961001 	ldr	r1, [r6, r1]
  4f0278:	e7962002 	ldr	r2, [r6, r2]
  4f027c:	e2811008 	add	r1, r1, #8	; 0x8
  4f0280:	e2822008 	add	r2, r2, #8	; 0x8
  4f0284:	ee889a87 	fdivs	s18, s17, s14
  4f0288:	ee3abacb 	fsubs	s22, s21, s22
  4f028c:	ee388a68 	fsubs	s16, s16, s17
  4f0290:	ed84bacb 	fsts	s22, [r4, #812]
  4f0294:	eeca8a87 	fdivs	s17, s21, s14
  4f0298:	ed848aca 	fsts	s16, [r4, #808]
  4f029c:	e1cd05b8 	strh	r0, [sp, #88]
  4f02a0:	ed1f8a1e 	flds	s16, [pc, #-120]
  4f02a4:	e594302c 	ldr	r3, [r4, #44]
  4f02a8:	e3a00008 	mov	r0, #8	; 0x8
  4f02ac:	edcd6a12 	fsts	s13, [sp, #72]
  4f02b0:	e1cd05b6 	strh	r0, [sp, #86]
  4f02b4:	e58d5040 	str	r5, [sp, #64]
  4f02b8:	ed8d8a19 	fsts	s16, [sp, #100]
  4f02bc:	e58d103c 	str	r1, [sp, #60]
  4f02c0:	ed8d8a13 	fsts	s16, [sp, #76]
  4f02c4:	e58d205c 	str	r2, [sp, #92]
  4f02c8:	ed8d8a1a 	fsts	s16, [sp, #104]
  4f02cc:	e1cd55ba 	strh	r5, [sp, #90]
  4f02d0:	ed8d8a1b 	fsts	s16, [sp, #108]
  4f02d4:	e5cd5054 	strb	r5, [sp, #84]
  4f02d8:	e28d00a0 	add	r0, sp, #160	; 0xa0
  4f02dc:	e58d5044 	str	r5, [sp, #68]
  4f02e0:	e1a01004 	mov	r1, r4
  4f02e4:	e58d5060 	str	r5, [sp, #96]
  4f02e8:	ed5faa32 	flds	s21, [pc, #-200]
  4f02ec:	eeb77a00 	fconsts	s14, #112
  4f02f0:	eeb49ae7 	fcmpes	s18, s15
  4f02f4:	ed8d7a14 	fsts	s14, [sp, #80]
  4f02f8:	e5933000 	ldr	r3, [r3]
  4f02fc:	ed8d7a2d 	fsts	s14, [sp, #180]
  4f0300:	edcd7a19 	fsts	s15, [sp, #100]
  4f0304:	edcd9a1c 	fsts	s19, [sp, #112]
  4f0308:	ed8daa1d 	fsts	s20, [sp, #116]
  4f030c:	ed8d8a2b 	fsts	s16, [sp, #172]
  4f0310:	ed8d8a2c 	fsts	s16, [sp, #176]
  4f0314:	e2833001 	add	r3, r3, #1	; 0x1
  4f0318:	e1cd35ba 	strh	r3, [sp, #90]
  4f031c:	e28d305c 	add	r3, sp, #92	; 0x5c
  4f0320:	e58d3040 	str	r3, [sp, #64]
  4f0324:	eef1fa10 	fmstat
  4f0328:	e5943000 	ldr	r3, [r4]
  4f032c:	ceb0ba49 	fcpysgt	s22, s18
  4f0330:	e5946184 	ldr	r6, [r4, #388]
  4f0334:	ceb09a67 	fcpysgt	s18, s15
  4f0338:	deb0ba67 	fcpysle	s22, s15
  4f033c:	e1a0e00f 	mov	lr, pc
  4f0340:	e593f06c 	ldr	pc, [r3, #108]
  4f0344:	eddd7a2a 	flds	s15, [sp, #168]
  4f0348:	e28d20ac 	add	r2, sp, #172	; 0xac
  4f034c:	e1a00006 	mov	r0, r6
  4f0350:	ee876aaa 	fdivs	s12, s15, s21
  4f0354:	ee161a10 	fmrs	r1, s12
  4f0358:	ee3b9a49 	fsubs	s18, s22, s18
  4f035c:	eb11e6e1 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f0360:	e28d0094 	add	r0, sp, #148	; 0x94
  4f0364:	e1a01004 	mov	r1, r4
  4f0368:	e5943000 	ldr	r3, [r4]
  4f036c:	e5946184 	ldr	r6, [r4, #388]
  4f0370:	e1a0e00f 	mov	lr, pc
  4f0374:	e593f06c 	ldr	pc, [r3, #108]
  4f0378:	e5943000 	ldr	r3, [r4]
  4f037c:	e28d0088 	add	r0, sp, #136	; 0x88
  4f0380:	e1a01004 	mov	r1, r4
  4f0384:	eddd7a25 	flds	s15, [sp, #148]
  4f0388:	eec79aaa 	fdivs	s19, s15, s21
  4f038c:	e1a0e00f 	mov	lr, pc
  4f0390:	e593f06c 	ldr	pc, [r3, #108]
  4f0394:	eddd7a23 	flds	s15, [sp, #140]
  4f0398:	edd46ab4 	flds	s13, [r4, #720]
  4f039c:	ed1f7a5e 	flds	s14, [pc, #-376]
  4f03a0:	e1a00006 	mov	r0, r6
  4f03a4:	e28d10d0 	add	r1, sp, #208	; 0xd0
  4f03a8:	eec77aaa 	fdivs	s15, s15, s21
  4f03ac:	edcd9a34 	fsts	s19, [sp, #208]
  4f03b0:	ee266a87 	fmuls	s12, s13, s14
  4f03b4:	edcd7a35 	fsts	s15, [sp, #212]
  4f03b8:	ee162a10 	fmrs	r2, s12
  4f03bc:	eb11e727 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4f03c0:	e28d103c 	add	r1, sp, #60	; 0x3c
  4f03c4:	e5940184 	ldr	r0, [r4, #388]
  4f03c8:	eb11e545 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4f03cc:	e5940184 	ldr	r0, [r4, #388]
  4f03d0:	eb11e5dc 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4f03d4:	ee786aa8 	fadds	s13, s17, s17
  4f03d8:	ed947abc 	flds	s14, [r4, #752]
  4f03dc:	ed848a63 	fsts	s16, [r4, #396]
  4f03e0:	ed848a64 	fsts	s16, [r4, #400]
  4f03e4:	e5940184 	ldr	r0, [r4, #388]
  4f03e8:	e2841f62 	add	r1, r4, #392	; 0x188
  4f03ec:	ee667aa8 	fmuls	s15, s13, s17
  4f03f0:	ee369a89 	fadds	s18, s13, s18
  4f03f4:	ee777aa7 	fadds	s15, s15, s15
  4f03f8:	ee497a09 	fmacs	s15, s18, s18
  4f03fc:	eeb87a47 	fuitos	s14, s14
  4f0400:	ee676a27 	fmuls	s13, s14, s15
  4f0404:	ed847a62 	fsts	s14, [r4, #392]
  4f0408:	eef27a08 	fconsts	s15, #40
  4f040c:	eec67aa7 	fdivs	s15, s13, s15
  4f0410:	edc47a65 	fsts	s15, [r4, #404]
  4f0414:	eb11e64b 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4f0418:	e5946150 	ldr	r6, [r4, #336]
  4f041c:	e1560005 	cmp	r6, r5
  4f0420:	0a000048 	beq	4f0548 <_ZN7Jetpack10CreateBodyEv+0x51c>
  4f0424:	e51f1234 	ldr	r1, [pc, #-564]	; 4f01f8 <_ZN7Jetpack10CreateBodyEv+0x1cc>
  4f0428:	e3a00014 	mov	r0, #20	; 0x14
  4f042c:	e3002658 	movw	r2, #1624	; 0x658
  4f0430:	e3a03001 	mov	r3, #1	; 0x1
  4f0434:	e08f1001 	add	r1, pc, r1
  4f0438:	e5946184 	ldr	r6, [r4, #388]
  4f043c:	ebfa6f9a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f0440:	ed808a02 	fsts	s16, [r0, #8]
  4f0444:	ed808a01 	fsts	s16, [r0, #4]
  4f0448:	e5805010 	str	r5, [r0, #16]
  4f044c:	e5804000 	str	r4, [r0]
  4f0450:	e580500c 	str	r5, [r0, #12]
  4f0454:	e58600a4 	str	r0, [r6, #164]
  4f0458:	e5942184 	ldr	r2, [r4, #388]
  4f045c:	e1a00004 	mov	r0, r4
  4f0460:	e5943000 	ldr	r3, [r4]
  4f0464:	e59210a4 	ldr	r1, [r2, #164]
  4f0468:	e1a0e00f 	mov	lr, pc
  4f046c:	e593f13c 	ldr	pc, [r3, #316]
  4f0470:	e59432dc 	ldr	r3, [r4, #732]
  4f0474:	e3530000 	cmp	r3, #0	; 0x0
  4f0478:	da000011 	ble	4f04c4 <_ZN7Jetpack10CreateBodyEv+0x498>
  4f047c:	eef56a00 	fconsts	s13, #80
  4f0480:	e3a03000 	mov	r3, #0	; 0x0
  4f0484:	e1a02003 	mov	r2, r3
  4f0488:	ed1f7a98 	flds	s14, [pc, #-608]
  4f048c:	edd47abc 	flds	s15, [r4, #752]
  4f0490:	eef87a67 	fuitos	s15, s15
  4f0494:	e59412e0 	ldr	r1, [r4, #736]
  4f0498:	e2822001 	add	r2, r2, #1	; 0x1
  4f049c:	e0811003 	add	r1, r1, r3
  4f04a0:	ee677aa6 	fmuls	s15, s15, s13
  4f04a4:	edc17a0e 	fsts	s15, [r1, #56]
  4f04a8:	e59412e0 	ldr	r1, [r4, #736]
  4f04ac:	e0811003 	add	r1, r1, r3
  4f04b0:	ed817a0f 	fsts	s14, [r1, #60]
  4f04b4:	e59412dc 	ldr	r1, [r4, #732]
  4f04b8:	e2833050 	add	r3, r3, #80	; 0x50
  4f04bc:	e1510002 	cmp	r1, r2
  4f04c0:	cafffff1 	bgt	4f048c <_ZN7Jetpack10CreateBodyEv+0x460>
  4f04c4:	e28dd0d8 	add	sp, sp, #216	; 0xd8
  4f04c8:	ecbd8b08 	vldmia	sp!, {d8-d11}
  4f04cc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f04d0:	e51f02dc 	ldr	r0, [pc, #-732]	; 4f01fc <_ZN7Jetpack10CreateBodyEv+0x1d0>
  4f04d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4f04d8:	e51f22e0 	ldr	r2, [pc, #-736]	; 4f0200 <_ZN7Jetpack10CreateBodyEv+0x1d4>
  4f04dc:	e51f32e0 	ldr	r3, [pc, #-736]	; 4f0204 <_ZN7Jetpack10CreateBodyEv+0x1d8>
  4f04e0:	e08f0000 	add	r0, pc, r0
  4f04e4:	e08f2002 	add	r2, pc, r2
  4f04e8:	e08f3003 	add	r3, pc, r3
  4f04ec:	ebfa03a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f04f0:	e5940024 	ldr	r0, [r4, #36]
  4f04f4:	eafffefb 	b	4f00e8 <_ZN7Jetpack10CreateBodyEv+0xbc>
  4f04f8:	e51f02f8 	ldr	r0, [pc, #-760]	; 4f0208 <_ZN7Jetpack10CreateBodyEv+0x1dc>
  4f04fc:	e3a010a6 	mov	r1, #166	; 0xa6
  4f0500:	e51f22fc 	ldr	r2, [pc, #-764]	; 4f020c <_ZN7Jetpack10CreateBodyEv+0x1e0>
  4f0504:	e51f32fc 	ldr	r3, [pc, #-764]	; 4f0210 <_ZN7Jetpack10CreateBodyEv+0x1e4>
  4f0508:	e08f0000 	add	r0, pc, r0
  4f050c:	e08f2002 	add	r2, pc, r2
  4f0510:	e08f3003 	add	r3, pc, r3
  4f0514:	ebfa0399 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f0518:	e5940024 	ldr	r0, [r4, #36]
  4f051c:	eafffed9 	b	4f0088 <_ZN7Jetpack10CreateBodyEv+0x5c>
  4f0520:	e51f0314 	ldr	r0, [pc, #-788]	; 4f0214 <_ZN7Jetpack10CreateBodyEv+0x1e8>
  4f0524:	e3a010a6 	mov	r1, #166	; 0xa6
  4f0528:	e51f2318 	ldr	r2, [pc, #-792]	; 4f0218 <_ZN7Jetpack10CreateBodyEv+0x1ec>
  4f052c:	e51f3318 	ldr	r3, [pc, #-792]	; 4f021c <_ZN7Jetpack10CreateBodyEv+0x1f0>
  4f0530:	e08f0000 	add	r0, pc, r0
  4f0534:	e08f2002 	add	r2, pc, r2
  4f0538:	e08f3003 	add	r3, pc, r3
  4f053c:	ebfa038f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f0540:	e5940024 	ldr	r0, [r4, #36]
  4f0544:	eafffeda 	b	4f00b4 <_ZN7Jetpack10CreateBodyEv+0x88>
  4f0548:	e51f1330 	ldr	r1, [pc, #-816]	; 4f0220 <_ZN7Jetpack10CreateBodyEv+0x1f4>
  4f054c:	e3a00014 	mov	r0, #20	; 0x14
  4f0550:	e300265a 	movw	r2, #1626	; 0x65a
  4f0554:	e3a03001 	mov	r3, #1	; 0x1
  4f0558:	e08f1001 	add	r1, pc, r1
  4f055c:	e5945184 	ldr	r5, [r4, #388]
  4f0560:	ebfa6f51 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f0564:	ed808a02 	fsts	s16, [r0, #8]
  4f0568:	ed808a01 	fsts	s16, [r0, #4]
  4f056c:	e5806010 	str	r6, [r0, #16]
  4f0570:	e5804000 	str	r4, [r0]
  4f0574:	e580600c 	str	r6, [r0, #12]
  4f0578:	e58500a4 	str	r0, [r5, #164]
  4f057c:	eaffffb5 	b	4f0458 <_ZN7Jetpack10CreateBodyEv+0x42c>
