/* _ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb
 * Character::setDestination(glitch::core::vector3d<float> const&, int, bool, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7583
 * Address: 0x005712f4  Size: 0x32c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7583
 * Status: analysis listing
 */

005712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>:
  5712f4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5712f8:	e1a07002 	mov	r7, r2
  5712fc:	e59f2318 	ldr	r2, [pc, #792]	; 57161c <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x328>
  571300:	e24dd060 	sub	sp, sp, #96	; 0x60
  571304:	e1a04000 	mov	r4, r0
  571308:	e1a05001 	mov	r5, r1
  57130c:	e79f2002 	ldr	r2, [pc, r2]
  571310:	e5dd6080 	ldrb	r6, [sp, #128]
  571314:	e5dda084 	ldrb	sl, [sp, #132]
  571318:	e5d22000 	ldrb	r2, [r2]
  57131c:	e3520000 	cmp	r2, #0	; 0x0
  571320:	13a03000 	movne	r3, #0	; 0x0
  571324:	158d305c 	strne	r3, [sp, #92]
  571328:	1a000072 	bne	5714f8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x204>
  57132c:	e3530000 	cmp	r3, #0	; 0x0
  571330:	e58d205c 	str	r2, [sp, #92]
  571334:	0a00006f 	beq	5714f8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x204>
  571338:	e3560000 	cmp	r6, #0	; 0x0
  57133c:	0a000033 	beq	571410 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x11c>
  571340:	e30038b8 	movw	r3, #2232	; 0x8b8
  571344:	e594902c 	ldr	r9, [r4, #44]
  571348:	e18400d3 	ldrd	r0, [r4, r3]
  57134c:	e1cd02f0 	strd	r0, [sp, #32]
  571350:	e3a00c01 	mov	r0, #256	; 0x100
  571354:	e1cd22d0 	ldrd	r2, [sp, #32]
  571358:	e3a01000 	mov	r1, #0	; 0x0
  57135c:	e0022000 	and	r2, r2, r0
  571360:	e0033001 	and	r3, r3, r1
  571364:	e3520c01 	cmp	r2, #256	; 0x100
  571368:	0a000097 	beq	5715cc <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x2d8>
  57136c:	e1a0c004 	mov	ip, r4
  571370:	e3a02000 	mov	r2, #0	; 0x0
  571374:	e3a08000 	mov	r8, #0	; 0x0
  571378:	e3560000 	cmp	r6, #0	; 0x0
  57137c:	12846e86 	addne	r6, r4, #2144	; 0x860
  571380:	e1a03008 	mov	r3, r8
  571384:	e1a01008 	mov	r1, r8
  571388:	e1a00009 	mov	r0, r9
  57138c:	13a05000 	movne	r5, #0	; 0x0
  571390:	1286600c 	addne	r6, r6, #12	; 0xc
  571394:	e58dc000 	str	ip, [sp]
  571398:	e3e0c000 	mvn	ip, #0	; 0x0
  57139c:	e58d5008 	str	r5, [sp, #8]
  5713a0:	e58d6010 	str	r6, [sp, #16]
  5713a4:	e58da014 	str	sl, [sp, #20]
  5713a8:	e58dc01c 	str	ip, [sp, #28]
  5713ac:	e58d8004 	str	r8, [sp, #4]
  5713b0:	e58d800c 	str	r8, [sp, #12]
  5713b4:	e58d8018 	str	r8, [sp, #24]
  5713b8:	ebf9ad94 	bl	3dca10 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi>
  5713bc:	e3500000 	cmp	r0, #0	; 0x0
  5713c0:	15c48af5 	strbne	r8, [r4, #2805]
  5713c4:	05c40af4 	strbeq	r0, [r4, #2804]
  5713c8:	03a03001 	moveq	r3, #1	; 0x1
  5713cc:	05c43af5 	strbeq	r3, [r4, #2805]
  5713d0:	e594302c 	ldr	r3, [r4, #44]
  5713d4:	edd37a12 	flds	s15, [r3, #72]
  5713d8:	ee171a90 	fmrs	r1, s15
  5713dc:	e5841afc 	str	r1, [r4, #2812]
  5713e0:	edd37a13 	flds	s15, [r3, #76]
  5713e4:	ee172a90 	fmrs	r2, s15
  5713e8:	e5842b00 	str	r2, [r4, #2816]
  5713ec:	edd37a14 	flds	s15, [r3, #80]
  5713f0:	ee173a90 	fmrs	r3, s15
  5713f4:	e5843b04 	str	r3, [r4, #2820]
  5713f8:	e5847868 	str	r7, [r4, #2152]
  5713fc:	e1a00004 	mov	r0, r4
  571400:	e3a01001 	mov	r1, #1	; 0x1
  571404:	eb008a60 	bl	593d8c <_ZN9Character14hasDestinationEb>
  571408:	e28dd060 	add	sp, sp, #96	; 0x60
  57140c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  571410:	e28d0050 	add	r0, sp, #80	; 0x50
  571414:	e1a01004 	mov	r1, r4
  571418:	e5943000 	ldr	r3, [r4]
  57141c:	e1a0e00f 	mov	lr, pc
  571420:	e593f06c 	ldr	pc, [r3, #108]
  571424:	eddf7a7a 	flds	s15, [pc, #488]
  571428:	ed9d7a14 	flds	s14, [sp, #80]
  57142c:	ee377a27 	fadds	s14, s14, s15
  571430:	e5943000 	ldr	r3, [r4]
  571434:	eddd6a15 	flds	s13, [sp, #84]
  571438:	e28d0038 	add	r0, sp, #56	; 0x38
  57143c:	e1a01004 	mov	r1, r4
  571440:	ee767aa7 	fadds	s15, s13, s15
  571444:	ed8d7a11 	fsts	s14, [sp, #68]
  571448:	eddd6a16 	flds	s13, [sp, #88]
  57144c:	ed9f7a71 	flds	s14, [pc, #452]
  571450:	ee367a87 	fadds	s14, s13, s14
  571454:	edcd7a12 	fsts	s15, [sp, #72]
  571458:	ed8d7a13 	fsts	s14, [sp, #76]
  57145c:	e1a0e00f 	mov	lr, pc
  571460:	e593f06c 	ldr	pc, [r3, #108]
  571464:	edd57a00 	flds	s15, [r5]
  571468:	ed9d7a0e 	flds	s14, [sp, #56]
  57146c:	ee377ac7 	fsubs	s14, s15, s14
  571470:	edcd7a0b 	fsts	s15, [sp, #44]
  571474:	ed9d6a0f 	flds	s12, [sp, #60]
  571478:	edd57a01 	flds	s15, [r5, #4]
  57147c:	edcd7a0c 	fsts	s15, [sp, #48]
  571480:	edd56a02 	flds	s13, [r5, #8]
  571484:	e1a00004 	mov	r0, r4
  571488:	e28d1044 	add	r1, sp, #68	; 0x44
  57148c:	e28d202c 	add	r2, sp, #44	; 0x2c
  571490:	e1a03006 	mov	r3, r6
  571494:	e3a0e001 	mov	lr, #1	; 0x1
  571498:	e28dc05c 	add	ip, sp, #92	; 0x5c
  57149c:	e58d6000 	str	r6, [sp]
  5714a0:	e58de008 	str	lr, [sp, #8]
  5714a4:	e58dc014 	str	ip, [sp, #20]
  5714a8:	e58de004 	str	lr, [sp, #4]
  5714ac:	ee777ac6 	fsubs	s15, s15, s12
  5714b0:	ed8d7a0b 	fsts	s14, [sp, #44]
  5714b4:	ed9d7a10 	flds	s14, [sp, #64]
  5714b8:	e58d600c 	str	r6, [sp, #12]
  5714bc:	e58d6010 	str	r6, [sp, #16]
  5714c0:	e58d6018 	str	r6, [sp, #24]
  5714c4:	ee367ac7 	fsubs	s14, s13, s14
  5714c8:	edcd7a0c 	fsts	s15, [sp, #48]
  5714cc:	ed8d7a0d 	fsts	s14, [sp, #52]
  5714d0:	ebf96d3f 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  5714d4:	e3500000 	cmp	r0, #0	; 0x0
  5714d8:	1a000006 	bne	5714f8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x204>
  5714dc:	e59d305c 	ldr	r3, [sp, #92]
  5714e0:	e3530000 	cmp	r3, #0	; 0x0
  5714e4:	0a000003 	beq	5714f8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x204>
  5714e8:	e5933020 	ldr	r3, [r3, #32]
  5714ec:	e5933000 	ldr	r3, [r3]
  5714f0:	e3530000 	cmp	r3, #0	; 0x0
  5714f4:	0affff91 	beq	571340 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x4c>
  5714f8:	edd57a00 	flds	s15, [r5]
  5714fc:	e594302c 	ldr	r3, [r4, #44]
  571500:	ee170a90 	fmrs	r0, s15
  571504:	e5840afc 	str	r0, [r4, #2812]
  571508:	edd57a01 	flds	s15, [r5, #4]
  57150c:	ee171a90 	fmrs	r1, s15
  571510:	e5841b00 	str	r1, [r4, #2816]
  571514:	edd57a02 	flds	s15, [r5, #8]
  571518:	ee172a90 	fmrs	r2, s15
  57151c:	e5842b04 	str	r2, [r4, #2820]
  571520:	edd57a00 	flds	s15, [r5]
  571524:	edc37a12 	fsts	s15, [r3, #72]
  571528:	edd57a01 	flds	s15, [r5, #4]
  57152c:	edc37a13 	fsts	s15, [r3, #76]
  571530:	edd57a02 	flds	s15, [r5, #8]
  571534:	edc37a14 	fsts	s15, [r3, #80]
  571538:	e594202c 	ldr	r2, [r4, #44]
  57153c:	e3a03001 	mov	r3, #1	; 0x1
  571540:	e5c23085 	strb	r3, [r2, #133]
  571544:	e594202c 	ldr	r2, [r4, #44]
  571548:	e5823058 	str	r3, [r2, #88]
  57154c:	e59d305c 	ldr	r3, [sp, #92]
  571550:	e3530000 	cmp	r3, #0	; 0x0
  571554:	1affffa7 	bne	5713f8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x104>
  571558:	e594202c 	ldr	r2, [r4, #44]
  57155c:	eddf7a2c 	flds	s15, [pc, #176]
  571560:	e5921030 	ldr	r1, [r2, #48]
  571564:	e5821034 	str	r1, [r2, #52]
  571568:	e594202c 	ldr	r2, [r4, #44]
  57156c:	e592103c 	ldr	r1, [r2, #60]
  571570:	e5821040 	str	r1, [r2, #64]
  571574:	e3e01000 	mvn	r1, #0	; 0x0
  571578:	e594202c 	ldr	r2, [r4, #44]
  57157c:	e5821054 	str	r1, [r2, #84]
  571580:	e594202c 	ldr	r2, [r4, #44]
  571584:	e582305c 	str	r3, [r2, #92]
  571588:	e594202c 	ldr	r2, [r4, #44]
  57158c:	edc27a18 	fsts	s15, [r2, #96]
  571590:	e594202c 	ldr	r2, [r4, #44]
  571594:	e5c23064 	strb	r3, [r2, #100]
  571598:	e594202c 	ldr	r2, [r4, #44]
  57159c:	e5c23065 	strb	r3, [r2, #101]
  5715a0:	e594202c 	ldr	r2, [r4, #44]
  5715a4:	e5c23066 	strb	r3, [r2, #102]
  5715a8:	e594202c 	ldr	r2, [r4, #44]
  5715ac:	edc27a1a 	fsts	s15, [r2, #104]
  5715b0:	edc27a1b 	fsts	s15, [r2, #108]
  5715b4:	e594202c 	ldr	r2, [r4, #44]
  5715b8:	edc27a1c 	fsts	s15, [r2, #112]
  5715bc:	edc27a1d 	fsts	s15, [r2, #116]
  5715c0:	e594202c 	ldr	r2, [r4, #44]
  5715c4:	e5c23084 	strb	r3, [r2, #132]
  5715c8:	eaffff8a 	b	5713f8 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x104>
  5715cc:	e3530000 	cmp	r3, #0	; 0x0
  5715d0:	1affff65 	bne	57136c <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x78>
  5715d4:	e1cd22d0 	ldrd	r2, [sp, #32]
  5715d8:	e3a00502 	mov	r0, #8388608	; 0x800000
  5715dc:	e3a01000 	mov	r1, #0	; 0x0
  5715e0:	e0022000 	and	r2, r2, r0
  5715e4:	e0033001 	and	r3, r3, r1
  5715e8:	e3520502 	cmp	r2, #8388608	; 0x800000
  5715ec:	1affff5e 	bne	57136c <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x78>
  5715f0:	e3530000 	cmp	r3, #0	; 0x0
  5715f4:	1affff5c 	bne	57136c <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x78>
  5715f8:	e5943000 	ldr	r3, [r4]
  5715fc:	e1a00004 	mov	r0, r4
  571600:	e1a0e00f 	mov	lr, pc
  571604:	e593f140 	ldr	pc, [r3, #320]
  571608:	e3a02001 	mov	r2, #1	; 0x1
  57160c:	e1a0c000 	mov	ip, r0
  571610:	eaffff57 	b	571374 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb+0x80>
  571614:	00000000 	.word	0x00000000
  571618:	42480000 	.word	0x42480000
  57161c:	00914758 	.word	0x00914758
