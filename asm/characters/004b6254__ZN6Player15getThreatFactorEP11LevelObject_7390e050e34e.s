/* _ZN6Player15getThreatFactorEP11LevelObject
 * Player::getThreatFactor(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2787
 * Address: 0x004b6254  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 2787
 * Status: analysis listing
 */

004b6254 <_ZN6Player15getThreatFactorEP11LevelObject>:
  4b6254:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b6258:	ed2d8b02 	vstmdb	sp!, {d8}
  4b625c:	e591c04c 	ldr	ip, [r1, #76]
  4b6260:	e1a04001 	mov	r4, r1
  4b6264:	e1a05000 	mov	r5, r0
  4b6268:	e3a06002 	mov	r6, #2	; 0x2
  4b626c:	e3a07000 	mov	r7, #0	; 0x0
  4b6270:	e1cc01d8 	ldrd	r0, [ip, #24]
  4b6274:	e0002006 	and	r2, r0, r6
  4b6278:	e0013007 	and	r3, r1, r7
  4b627c:	e1926003 	orrs	r6, r2, r3
  4b6280:	1a00000d 	bne	4b62bc <_ZN6Player15getThreatFactorEP11LevelObject+0x68>
  4b6284:	e3a06008 	mov	r6, #8	; 0x8
  4b6288:	e3a07000 	mov	r7, #0	; 0x0
  4b628c:	e0002006 	and	r2, r0, r6
  4b6290:	e0013007 	and	r3, r1, r7
  4b6294:	e1921003 	orrs	r1, r2, r3
  4b6298:	1a000045 	bne	4b63b4 <_ZN6Player15getThreatFactorEP11LevelObject+0x160>
  4b629c:	eeb78a00 	fconsts	s16, #112
  4b62a0:	e5dc3020 	ldrb	r3, [ip, #32]
  4b62a4:	eddf7a6a 	flds	s15, [pc, #424]
  4b62a8:	e3530000 	cmp	r3, #0	; 0x0
  4b62ac:	1eb08a67 	fcpysne	s16, s15
  4b62b0:	ee180a10 	fmrs	r0, s16
  4b62b4:	ecbd8b02 	vldmia	sp!, {d8}
  4b62b8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b62bc:	ebfb6884 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4b62c0:	e59518d0 	ldr	r1, [r5, #2256]
  4b62c4:	e59428d0 	ldr	r2, [r4, #2256]
  4b62c8:	ebff4f94 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4b62cc:	e5953960 	ldr	r3, [r5, #2400]
  4b62d0:	e1540003 	cmp	r4, r3
  4b62d4:	e1a07000 	mov	r7, r0
  4b62d8:	0a000047 	beq	4b63fc <_ZN6Player15getThreatFactorEP11LevelObject+0x1a8>
  4b62dc:	eef67a00 	fconsts	s15, #96
  4b62e0:	eddf6a5c 	flds	s13, [pc, #368]
  4b62e4:	ed9f8a5c 	flds	s16, [pc, #368]
  4b62e8:	eeb77a00 	fconsts	s14, #112
  4b62ec:	e5943884 	ldr	r3, [r4, #2180]
  4b62f0:	e3530000 	cmp	r3, #0	; 0x0
  4b62f4:	0a000007 	beq	4b6318 <_ZN6Player15getThreatFactorEP11LevelObject+0xc4>
  4b62f8:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b62fc:	e3a00c01 	mov	r0, #256	; 0x100
  4b6300:	e3a01000 	mov	r1, #0	; 0x0
  4b6304:	e18480d3 	ldrd	r8, [r4, r3]
  4b6308:	e0082000 	and	r2, r8, r0
  4b630c:	e0093001 	and	r3, r9, r1
  4b6310:	e3520c01 	cmp	r2, #256	; 0x100
  4b6314:	0a000035 	beq	4b63f0 <_ZN6Player15getThreatFactorEP11LevelObject+0x19c>
  4b6318:	eeb08a66 	fcpys	s16, s13
  4b631c:	eef07a47 	fcpys	s15, s14
  4b6320:	e59438d0 	ldr	r3, [r4, #2256]
  4b6324:	e3530002 	cmp	r3, #2	; 0x2
  4b6328:	0eb08a00 	fconstseq	s16, #0
  4b632c:	0affffdf 	beq	4b62b0 <_ZN6Player15getThreatFactorEP11LevelObject+0x5c>
  4b6330:	e5943960 	ldr	r3, [r4, #2400]
  4b6334:	e284606c 	add	r6, r4, #108	; 0x6c
  4b6338:	e1a00006 	mov	r0, r6
  4b633c:	e3e01000 	mvn	r1, #0	; 0x0
  4b6340:	e1550003 	cmp	r5, r3
  4b6344:	1eb08a67 	fcpysne	s16, s15
  4b6348:	eb005c0c 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4b634c:	e3500000 	cmp	r0, #0	; 0x0
  4b6350:	0a000020 	beq	4b63d8 <_ZN6Player15getThreatFactorEP11LevelObject+0x184>
  4b6354:	eddf7a41 	flds	s15, [pc, #260]
  4b6358:	ee288a27 	fmuls	s16, s16, s15
  4b635c:	e1a00004 	mov	r0, r4
  4b6360:	eb02f5d3 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  4b6364:	e59438d0 	ldr	r3, [r4, #2256]
  4b6368:	e3500000 	cmp	r0, #0	; 0x0
  4b636c:	1ddf7a38 	fldsne	s15, [pc, #224]
  4b6370:	1e288a27 	fmulsne	s16, s16, s15
  4b6374:	e3530001 	cmp	r3, #1	; 0x1
  4b6378:	0a000003 	beq	4b638c <_ZN6Player15getThreatFactorEP11LevelObject+0x138>
  4b637c:	e3570000 	cmp	r7, #0	; 0x0
  4b6380:	0ef77a08 	fconstseq	s15, #120
  4b6384:	0e288a27 	fmulseq	s16, s16, s15
  4b6388:	0a000001 	beq	4b6394 <_ZN6Player15getThreatFactorEP11LevelObject+0x140>
  4b638c:	eddf7a30 	flds	s15, [pc, #192]
  4b6390:	ee288a27 	fmuls	s16, s16, s15
  4b6394:	ebfb684e 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4b6398:	e59518d0 	ldr	r1, [r5, #2256]
  4b639c:	e59428d0 	ldr	r2, [r4, #2256]
  4b63a0:	ebff4f79 	bl	48a18c <_ZN15FactionsManager18getReputationLevelEii>
  4b63a4:	ee070a10 	fmsr	s14, r0
  4b63a8:	eef87ac7 	fsitos	s15, s14
  4b63ac:	ee388a67 	fsubs	s16, s16, s15
  4b63b0:	eaffffbe 	b	4b62b0 <_ZN6Player15getThreatFactorEP11LevelObject+0x5c>
  4b63b4:	e1a00004 	mov	r0, r4
  4b63b8:	e5943000 	ldr	r3, [r4]
  4b63bc:	e1a0e00f 	mov	lr, pc
  4b63c0:	e593f120 	ldr	pc, [r3, #288]
  4b63c4:	ee070a90 	fmsr	s15, r0
  4b63c8:	eeb87ae7 	fsitos	s14, s15
  4b63cc:	eddf7a24 	flds	s15, [pc, #144]
  4b63d0:	ee278a27 	fmuls	s16, s14, s15
  4b63d4:	eaffffb5 	b	4b62b0 <_ZN6Player15getThreatFactorEP11LevelObject+0x5c>
  4b63d8:	e1a00006 	mov	r0, r6
  4b63dc:	e3a01041 	mov	r1, #65	; 0x41
  4b63e0:	eb005be6 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4b63e4:	e3500000 	cmp	r0, #0	; 0x0
  4b63e8:	0affffdb 	beq	4b635c <_ZN6Player15getThreatFactorEP11LevelObject+0x108>
  4b63ec:	eaffffd8 	b	4b6354 <_ZN6Player15getThreatFactorEP11LevelObject+0x100>
  4b63f0:	e3530000 	cmp	r3, #0	; 0x0
  4b63f4:	0affffc9 	beq	4b6320 <_ZN6Player15getThreatFactorEP11LevelObject+0xcc>
  4b63f8:	eaffffc6 	b	4b6318 <_ZN6Player15getThreatFactorEP11LevelObject+0xc4>
  4b63fc:	e3500000 	cmp	r0, #0	; 0x0
  4b6400:	1affffb5 	bne	4b62dc <_ZN6Player15getThreatFactorEP11LevelObject+0x88>
  4b6404:	e284606c 	add	r6, r4, #108	; 0x6c
  4b6408:	e3e01000 	mvn	r1, #0	; 0x0
  4b640c:	e1a00006 	mov	r0, r6
  4b6410:	eb005bda 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4b6414:	e3500000 	cmp	r0, #0	; 0x0
  4b6418:	1affffaf 	bne	4b62dc <_ZN6Player15getThreatFactorEP11LevelObject+0x88>
  4b641c:	e1a00006 	mov	r0, r6
  4b6420:	e3a01041 	mov	r1, #65	; 0x41
  4b6424:	eb005bd5 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4b6428:	e3500000 	cmp	r0, #0	; 0x0
  4b642c:	1affffaa 	bne	4b62dc <_ZN6Player15getThreatFactorEP11LevelObject+0x88>
  4b6430:	e1a00004 	mov	r0, r4
  4b6434:	eb02f59e 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  4b6438:	e3500000 	cmp	r0, #0	; 0x0
  4b643c:	1affffa6 	bne	4b62dc <_ZN6Player15getThreatFactorEP11LevelObject+0x88>
  4b6440:	eef67a08 	fconsts	s15, #104
  4b6444:	eddf6a07 	flds	s13, [pc, #28]
  4b6448:	ed9f8a07 	flds	s16, [pc, #28]
  4b644c:	eeb77a08 	fconsts	s14, #120
  4b6450:	eaffffa5 	b	4b62ec <_ZN6Player15getThreatFactorEP11LevelObject+0x98>
  4b6454:	00000000 	.word	0x00000000
  4b6458:	3fe66666 	.word	0x3fe66666
  4b645c:	3f666666 	.word	0x3f666666
  4b6460:	3dcccccc 	.word	0x3dcccccc
  4b6464:	3c23d70a 	.word	0x3c23d70a
  4b6468:	402ccccc 	.word	0x402ccccc
  4b646c:	3faccccc 	.word	0x3faccccc
