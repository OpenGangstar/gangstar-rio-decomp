/* _ZN8TrainCar10createBodyEv
 * TrainCar::createBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20904
 * Address: 0x004fa3c8  Size: 0x660
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20904
 * Status: analysis listing
 */

004fa3c8 <_ZN8TrainCar10createBodyEv>:
  4fa3c8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fa3cc:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  4fa3d0:	e59f7418 	ldr	r7, [pc, #1048]	; 4fa7f0 <_ZN8TrainCar10createBodyEv+0x428>
  4fa3d4:	e59f3418 	ldr	r3, [pc, #1048]	; 4fa7f4 <_ZN8TrainCar10createBodyEv+0x42c>
  4fa3d8:	e1a04000 	mov	r4, r0
  4fa3dc:	e08f7007 	add	r7, pc, r7
  4fa3e0:	e5900024 	ldr	r0, [r0, #36]
  4fa3e4:	e24ddf81 	sub	sp, sp, #516	; 0x204
  4fa3e8:	e7973003 	ldr	r3, [r7, r3]
  4fa3ec:	e3500000 	cmp	r0, #0	; 0x0
  4fa3f0:	e5938000 	ldr	r8, [r3]
  4fa3f4:	0a000181 	beq	4faa00 <_ZN8TrainCar10createBodyEv+0x638>
  4fa3f8:	e5903000 	ldr	r3, [r0]
  4fa3fc:	eddf7af8 	flds	s15, [pc, #992]
  4fa400:	e28d1f7b 	add	r1, sp, #492	; 0x1ec
  4fa404:	e59330a8 	ldr	r3, [r3, #168]
  4fa408:	edcd7a7d 	fsts	s15, [sp, #500]
  4fa40c:	edcd7a7b 	fsts	s15, [sp, #492]
  4fa410:	edcd7a7c 	fsts	s15, [sp, #496]
  4fa414:	e12fff33 	blx	r3
  4fa418:	e5940024 	ldr	r0, [r4, #36]
  4fa41c:	e3500000 	cmp	r0, #0	; 0x0
  4fa420:	0a000162 	beq	4fa9b0 <_ZN8TrainCar10createBodyEv+0x5e8>
  4fa424:	e5903000 	ldr	r3, [r0]
  4fa428:	eddf7aed 	flds	s15, [pc, #948]
  4fa42c:	e28d1f65 	add	r1, sp, #404	; 0x194
  4fa430:	e59330a0 	ldr	r3, [r3, #160]
  4fa434:	edcd7a67 	fsts	s15, [sp, #412]
  4fa438:	edcd7a65 	fsts	s15, [sp, #404]
  4fa43c:	edcd7a66 	fsts	s15, [sp, #408]
  4fa440:	eef77a00 	fconsts	s15, #112
  4fa444:	edcd7a68 	fsts	s15, [sp, #416]
  4fa448:	e12fff33 	blx	r3
  4fa44c:	e5940024 	ldr	r0, [r4, #36]
  4fa450:	e3500000 	cmp	r0, #0	; 0x0
  4fa454:	0a00014b 	beq	4fa988 <_ZN8TrainCar10createBodyEv+0x5c0>
  4fa458:	e3a01000 	mov	r1, #0	; 0x0
  4fa45c:	eb067a27 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4fa460:	e5943024 	ldr	r3, [r4, #36]
  4fa464:	e3530000 	cmp	r3, #0	; 0x0
  4fa468:	0a000164 	beq	4faa00 <_ZN8TrainCar10createBodyEv+0x638>
  4fa46c:	e1a00003 	mov	r0, r3
  4fa470:	e5933000 	ldr	r3, [r3]
  4fa474:	e1a0e00f 	mov	lr, pc
  4fa478:	e593f044 	ldr	pc, [r3, #68]
  4fa47c:	e1a01004 	mov	r1, r4
  4fa480:	e5943000 	ldr	r3, [r4]
  4fa484:	ed9faaeb 	flds	s20, [pc, #940]
  4fa488:	e3a05000 	mov	r5, #0	; 0x0
  4fa48c:	e3a06001 	mov	r6, #1	; 0x1
  4fa490:	e28db008 	add	fp, sp, #8	; 0x8
  4fa494:	ed9fcad3 	flds	s24, [pc, #844]
  4fa498:	e1a09005 	mov	r9, r5
  4fa49c:	e1a02000 	mov	r2, r0
  4fa4a0:	e28d0e1e 	add	r0, sp, #480	; 0x1e0
  4fa4a4:	ed929a05 	flds	s18, [r2, #20]
  4fa4a8:	ed92ba00 	flds	s22, [r2]
  4fa4ac:	edd2aa01 	flds	s21, [r2, #4]
  4fa4b0:	edd29a02 	flds	s19, [r2, #8]
  4fa4b4:	ed928a03 	flds	s16, [r2, #12]
  4fa4b8:	edd28a04 	flds	s17, [r2, #16]
  4fa4bc:	e1a0e00f 	mov	lr, pc
  4fa4c0:	e593f06c 	ldr	pc, [r3, #108]
  4fa4c4:	e28d2f55 	add	r2, sp, #340	; 0x154
  4fa4c8:	e5943000 	ldr	r3, [r4]
  4fa4cc:	e2822002 	add	r2, r2, #2	; 0x2
  4fa4d0:	e28d0f75 	add	r0, sp, #468	; 0x1d4
  4fa4d4:	e58d2004 	str	r2, [sp, #4]
  4fa4d8:	e1a01004 	mov	r1, r4
  4fa4dc:	edddda78 	flds	s27, [sp, #480]
  4fa4e0:	ed9dea79 	flds	s28, [sp, #484]
  4fa4e4:	edddca7a 	flds	s25, [sp, #488]
  4fa4e8:	e1a0e00f 	mov	lr, pc
  4fa4ec:	e593f06c 	ldr	pc, [r3, #108]
  4fa4f0:	ee79ca6c 	fsubs	s25, s18, s25
  4fa4f4:	ed9dda77 	flds	s26, [sp, #476]
  4fa4f8:	edddea76 	flds	s29, [sp, #472]
  4fa4fc:	ed9dfa75 	flds	s30, [sp, #468]
  4fa500:	e1a00008 	mov	r0, r8
  4fa504:	e28d1080 	add	r1, sp, #128	; 0x80
  4fa508:	e58d50ac 	str	r5, [sp, #172]
  4fa50c:	e5cd50a6 	strb	r5, [sp, #166]
  4fa510:	e5cd50a7 	strb	r5, [sp, #167]
  4fa514:	e5cd60a4 	strb	r6, [sp, #164]
  4fa518:	e5cd60a5 	strb	r6, [sp, #165]
  4fa51c:	e5cd60a8 	strb	r6, [sp, #168]
  4fa520:	e58d6080 	str	r6, [sp, #128]
  4fa524:	ee39dacd 	fsubs	s26, s19, s26
  4fa528:	eecc9a8a 	fdivs	s19, s25, s20
  4fa52c:	ee8d9a0a 	fdivs	s18, s26, s20
  4fa530:	edcd9a2e 	fsts	s19, [sp, #184]
  4fa534:	ee78da6d 	fsubs	s27, s16, s27
  4fa538:	ed8d9a2d 	fsts	s18, [sp, #180]
  4fa53c:	ed9f8aa8 	flds	s16, [pc, #672]
  4fa540:	ed8d8a21 	fsts	s16, [sp, #132]
  4fa544:	ed8d8a22 	fsts	s16, [sp, #136]
  4fa548:	ed8d8a23 	fsts	s16, [sp, #140]
  4fa54c:	ed8d8a24 	fsts	s16, [sp, #144]
  4fa550:	ed8d8a25 	fsts	s16, [sp, #148]
  4fa554:	ed8d8a26 	fsts	s16, [sp, #152]
  4fa558:	ed8d8a27 	fsts	s16, [sp, #156]
  4fa55c:	ed8d8a28 	fsts	s16, [sp, #160]
  4fa560:	ee38eace 	fsubs	s28, s17, s28
  4fa564:	ee7aeaee 	fsubs	s29, s21, s29
  4fa568:	eef7aa00 	fconsts	s21, #112
  4fa56c:	eecd8a8a 	fdivs	s17, s27, s20
  4fa570:	edcdaa2c 	fsts	s21, [sp, #176]
  4fa574:	eb11c5e0 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4fa578:	e59fe278 	ldr	lr, [pc, #632]	; 4fa7f8 <_ZN8TrainCar10createBodyEv+0x430>
  4fa57c:	e59fc278 	ldr	ip, [pc, #632]	; 4fa7fc <_ZN8TrainCar10createBodyEv+0x434>
  4fa580:	eddf7a99 	flds	s15, [pc, #612]
  4fa584:	e28d30fc 	add	r3, sp, #252	; 0xfc
  4fa588:	e28d1f47 	add	r1, sp, #284	; 0x11c
  4fa58c:	e797e00e 	ldr	lr, [r7, lr]
  4fa590:	e3a02004 	mov	r2, #4	; 0x4
  4fa594:	e797c00c 	ldr	ip, [r7, ip]
  4fa598:	e28ea008 	add	sl, lr, #8	; 0x8
  4fa59c:	e28dec01 	add	lr, sp, #256	; 0x100
  4fa5a0:	e28cc008 	add	ip, ip, #8	; 0x8
  4fa5a4:	e1a08000 	mov	r8, r0
  4fa5a8:	e58480b0 	str	r8, [r4, #176]
  4fa5ac:	e1a0000b 	mov	r0, fp
  4fa5b0:	e58850a4 	str	r5, [r8, #164]
  4fa5b4:	edcd7a04 	fsts	s15, [sp, #16]
  4fa5b8:	e1ce55ba 	strh	r5, [lr, #90]
  4fa5bc:	ed8d8a53 	fsts	s16, [sp, #332]
  4fa5c0:	ee3bfa4f 	fsubs	s30, s22, s30
  4fa5c4:	e1ce65b6 	strh	r6, [lr, #86]
  4fa5c8:	e58dc008 	str	ip, [sp, #8]
  4fa5cc:	ed8d8a54 	fsts	s16, [sp, #336]
  4fa5d0:	e58d5140 	str	r5, [sp, #320]
  4fa5d4:	ed8d8a05 	fsts	s16, [sp, #20]
  4fa5d8:	e58d5144 	str	r5, [sp, #324]
  4fa5dc:	ed8d8a06 	fsts	s16, [sp, #24]
  4fa5e0:	e5cd5154 	strb	r5, [sp, #340]
  4fa5e4:	ed8dca52 	fsts	s24, [sp, #328]
  4fa5e8:	e58d507c 	str	r5, [sp, #124]
  4fa5ec:	edcd9a3f 	fsts	s19, [sp, #252]
  4fa5f0:	e58da13c 	str	sl, [sp, #316]
  4fa5f4:	edcd9a40 	fsts	s19, [sp, #256]
  4fa5f8:	e58d600c 	str	r6, [sp, #12]
  4fa5fc:	e3e08000 	mvn	r8, #0	; 0x0
  4fa600:	e1ce85b8 	strh	r8, [lr, #88]
  4fa604:	edcd8a49 	fsts	s17, [sp, #292]
  4fa608:	edcd8a4b 	fsts	s17, [sp, #300]
  4fa60c:	e30f8ef8 	movw	r8, #65272	; 0xfef8
  4fa610:	ee8eba0a 	fdivs	s22, s28, s20
  4fa614:	e34f8fff 	movt	r8, #65535	; 0xffff
  4fa618:	eeceba8a 	fdivs	s23, s29, s20
  4fa61c:	ee3bba68 	fsubs	s22, s22, s17
  4fa620:	ee78baab 	fadds	s23, s17, s23
  4fa624:	ee7ccacd 	fsubs	s25, s25, s26
  4fa628:	ee7ddacf 	fsubs	s27, s27, s30
  4fa62c:	edc4ca48 	fsts	s25, [r4, #288]
  4fa630:	edcdba48 	fsts	s23, [sp, #288]
  4fa634:	edcdba4a 	fsts	s23, [sp, #296]
  4fa638:	ed8dba4c 	fsts	s22, [sp, #304]
  4fa63c:	ed8dba4e 	fsts	s22, [sp, #312]
  4fa640:	ee3eea6e 	fsubs	s28, s28, s29
  4fa644:	edc4da47 	fsts	s27, [r4, #284]
  4fa648:	eef17a68 	fnegs	s15, s17
  4fa64c:	ed84ea46 	fsts	s28, [r4, #280]
  4fa650:	edcd7a4d 	fsts	s15, [sp, #308]
  4fa654:	edcd7a47 	fsts	s15, [sp, #284]
  4fa658:	edcd9a41 	fsts	s19, [sp, #260]
  4fa65c:	edcd9a42 	fsts	s19, [sp, #264]
  4fa660:	ed8d9a43 	fsts	s18, [sp, #268]
  4fa664:	ed8d9a44 	fsts	s18, [sp, #272]
  4fa668:	ed8d9a45 	fsts	s18, [sp, #276]
  4fa66c:	ed8d9a46 	fsts	s18, [sp, #280]
  4fa670:	eb11b75a 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4fa674:	e59fc184 	ldr	ip, [pc, #388]	; 4fa800 <_ZN8TrainCar10createBodyEv+0x438>
  4fa678:	e30feef6 	movw	lr, #65270	; 0xfef6
  4fa67c:	e58db140 	str	fp, [sp, #320]
  4fa680:	e34fefff 	movt	lr, #65535	; 0xffff
  4fa684:	e28dbc02 	add	fp, sp, #512	; 0x200
  4fa688:	e30f3efa 	movw	r3, #65274	; 0xfefa
  4fa68c:	e797c00c 	ldr	ip, [r7, ip]
  4fa690:	e18b60be 	strh	r6, [fp, lr]
  4fa694:	e34f3fff 	movt	r3, #65535	; 0xffff
  4fa698:	e28dec01 	add	lr, sp, #256	; 0x100
  4fa69c:	e28d00f8 	add	r0, sp, #248	; 0xf8
  4fa6a0:	e18b50b3 	strh	r5, [fp, r3]
  4fa6a4:	e3a02006 	mov	r2, #6	; 0x6
  4fa6a8:	e3e03000 	mvn	r3, #0	; 0x0
  4fa6ac:	e1ce55ba 	strh	r5, [lr, #90]
  4fa6b0:	e1ce35b8 	strh	r3, [lr, #88]
  4fa6b4:	e3e07000 	mvn	r7, #0	; 0x0
  4fa6b8:	e59d1004 	ldr	r1, [sp, #4]
  4fa6bc:	e2400002 	sub	r0, r0, #2	; 0x2
  4fa6c0:	e18b70b8 	strh	r7, [fp, r8]
  4fa6c4:	e28c7008 	add	r7, ip, #8	; 0x8
  4fa6c8:	e3a0c008 	mov	ip, #8	; 0x8
  4fa6cc:	e1cec5b6 	strh	ip, [lr, #86]
  4fa6d0:	ed8d8a53 	fsts	s16, [sp, #332]
  4fa6d4:	e58d50e0 	str	r5, [sp, #224]
  4fa6d8:	e58d50e4 	str	r5, [sp, #228]
  4fa6dc:	ed8d8a3b 	fsts	s16, [sp, #236]
  4fa6e0:	e5cd50f4 	strb	r5, [sp, #244]
  4fa6e4:	ed8d8a61 	fsts	s16, [sp, #388]
  4fa6e8:	e58d517c 	str	r5, [sp, #380]
  4fa6ec:	edcdaa54 	fsts	s21, [sp, #336]
  4fa6f0:	e58da0dc 	str	sl, [sp, #220]
  4fa6f4:	ed8dca3a 	fsts	s24, [sp, #232]
  4fa6f8:	e58d7178 	str	r7, [sp, #376]
  4fa6fc:	edcdaa3c 	fsts	s21, [sp, #240]
  4fa700:	ebf9da2b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4fa704:	e30feed6 	movw	lr, #65238	; 0xfed6
  4fa708:	e30f3eda 	movw	r3, #65242	; 0xfeda
  4fa70c:	e30fced8 	movw	ip, #65240	; 0xfed8
  4fa710:	e34fefff 	movt	lr, #65535	; 0xffff
  4fa714:	e34f3fff 	movt	r3, #65535	; 0xffff
  4fa718:	e28d8c02 	add	r8, sp, #512	; 0x200
  4fa71c:	e34fcfff 	movt	ip, #65535	; 0xffff
  4fa720:	e28d00d8 	add	r0, sp, #216	; 0xd8
  4fa724:	e3a02006 	mov	r2, #6	; 0x6
  4fa728:	e18860be 	strh	r6, [r8, lr]
  4fa72c:	e2400002 	sub	r0, r0, #2	; 0x2
  4fa730:	e18850b3 	strh	r5, [r8, r3]
  4fa734:	e3e0b000 	mvn	fp, #0	; 0x0
  4fa738:	e59d1004 	ldr	r1, [sp, #4]
  4fa73c:	ed8d8a5a 	fsts	s16, [sp, #360]
  4fa740:	e188b0bc 	strh	fp, [r8, ip]
  4fa744:	ed8d8a33 	fsts	s16, [sp, #204]
  4fa748:	e28dcf5e 	add	ip, sp, #376	; 0x178
  4fa74c:	e5cd50d4 	strb	r5, [sp, #212]
  4fa750:	e58dc0e0 	str	ip, [sp, #224]
  4fa754:	ed8dca32 	fsts	s24, [sp, #200]
  4fa758:	e58d5160 	str	r5, [sp, #352]
  4fa75c:	edcdaa34 	fsts	s21, [sp, #208]
  4fa760:	e58d50c0 	str	r5, [sp, #192]
  4fa764:	edcd8a60 	fsts	s17, [sp, #384]
  4fa768:	e58d50c4 	str	r5, [sp, #196]
  4fa76c:	ed8dba62 	fsts	s22, [sp, #392]
  4fa770:	e58da0bc 	str	sl, [sp, #188]
  4fa774:	ed8d9a63 	fsts	s18, [sp, #396]
  4fa778:	e58d715c 	str	r7, [sp, #348]
  4fa77c:	edcd9a64 	fsts	s19, [sp, #400]
  4fa780:	ebf9da0b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4fa784:	e59400b0 	ldr	r0, [r4, #176]
  4fa788:	e28d10dc 	add	r1, sp, #220	; 0xdc
  4fa78c:	e28d3f57 	add	r3, sp, #348	; 0x15c
  4fa790:	ed8d9a5c 	fsts	s18, [sp, #368]
  4fa794:	e58d30c0 	str	r3, [sp, #192]
  4fa798:	edcd9a5d 	fsts	s19, [sp, #372]
  4fa79c:	edcd8a59 	fsts	s17, [sp, #356]
  4fa7a0:	edcdba5b 	fsts	s23, [sp, #364]
  4fa7a4:	eb11bc4e 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4fa7a8:	e28d10bc 	add	r1, sp, #188	; 0xbc
  4fa7ac:	e59400b0 	ldr	r0, [r4, #176]
  4fa7b0:	eb11bc4b 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4fa7b4:	e5943000 	ldr	r3, [r4]
  4fa7b8:	e28d0f72 	add	r0, sp, #456	; 0x1c8
  4fa7bc:	e1a01004 	mov	r1, r4
  4fa7c0:	e59450b0 	ldr	r5, [r4, #176]
  4fa7c4:	e1a0e00f 	mov	lr, pc
  4fa7c8:	e593f06c 	ldr	pc, [r3, #108]
  4fa7cc:	e5943024 	ldr	r3, [r4, #36]
  4fa7d0:	eddd7a74 	flds	s15, [sp, #464]
  4fa7d4:	ee878a8a 	fdivs	s16, s15, s20
  4fa7d8:	e3530000 	cmp	r3, #0	; 0x0
  4fa7dc:	0a00007d 	beq	4fa9d8 <_ZN8TrainCar10createBodyEv+0x610>
  4fa7e0:	ea000018 	b	4fa848 <_ZN8TrainCar10createBodyEv+0x480>
  4fa7e4:	00000000 	.word	0x00000000
  4fa7e8:	3e4ccccd 	.word	0x3e4ccccd
  4fa7ec:	3c23d70a 	.word	0x3c23d70a
  4fa7f0:	0098b0c8 	.word	0x0098b0c8
  4fa7f4:	0000192c 	.word	0x0000192c
  4fa7f8:	000026a0 	.word	0x000026a0
  4fa7fc:	00001828 	.word	0x00001828
  4fa800:	0000084c 	.word	0x0000084c
  4fa804:	008493d8 	.word	0x008493d8
  4fa808:	0082f3fc 	.word	0x0082f3fc
  4fa80c:	0084a0e4 	.word	0x0084a0e4
  4fa810:	0082f430 	.word	0x0082f430
  4fa814:	0082f3d4 	.word	0x0082f3d4
  4fa818:	0084a0bc 	.word	0x0084a0bc
  4fa81c:	0082f408 	.word	0x0082f408
  4fa820:	0082f3ac 	.word	0x0082f3ac
  4fa824:	0084a094 	.word	0x0084a094
  4fa828:	0082f3e0 	.word	0x0082f3e0
  4fa82c:	0082f384 	.word	0x0082f384
  4fa830:	0084a06c 	.word	0x0084a06c
  4fa834:	0082f3b8 	.word	0x0082f3b8
  4fa838:	42c80000 	.word	0x42c80000
  4fa83c:	00000000 	.word	0x00000000
  4fa840:	3c8efa35 	.word	0x3c8efa35
  4fa844:	461c4000 	.word	0x461c4000
  4fa848:	e1a00003 	mov	r0, r3
  4fa84c:	e5933000 	ldr	r3, [r3]
  4fa850:	e1a0e00f 	mov	lr, pc
  4fa854:	e593f050 	ldr	pc, [r3, #80]
  4fa858:	e28d2f6f 	add	r2, sp, #444	; 0x1bc
  4fa85c:	ee181a10 	fmrs	r1, s16
  4fa860:	ed5f9a0c 	flds	s19, [pc, #-48]
  4fa864:	ee3bba6b 	fsubs	s22, s22, s23
  4fa868:	ed1f9a0d 	flds	s18, [pc, #-52]
  4fa86c:	e1a03000 	mov	r3, r0
  4fa870:	e1a00005 	mov	r0, r5
  4fa874:	edd36a08 	flds	s13, [r3, #32]
  4fa878:	ed937a09 	flds	s14, [r3, #36]
  4fa87c:	edd37a0a 	flds	s15, [r3, #40]
  4fa880:	edcd6a6f 	fsts	s13, [sp, #444]
  4fa884:	ed8d7a70 	fsts	s14, [sp, #448]
  4fa888:	edcd7a71 	fsts	s15, [sp, #452]
  4fa88c:	eb11bd95 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4fa890:	e28d0e1b 	add	r0, sp, #432	; 0x1b0
  4fa894:	e1a01004 	mov	r1, r4
  4fa898:	e5943000 	ldr	r3, [r4]
  4fa89c:	e59450b0 	ldr	r5, [r4, #176]
  4fa8a0:	e1a0e00f 	mov	lr, pc
  4fa8a4:	e593f06c 	ldr	pc, [r3, #108]
  4fa8a8:	e5943000 	ldr	r3, [r4]
  4fa8ac:	e28d0f69 	add	r0, sp, #420	; 0x1a4
  4fa8b0:	e1a01004 	mov	r1, r4
  4fa8b4:	eddd7a6c 	flds	s15, [sp, #432]
  4fa8b8:	ee878aa9 	fdivs	s16, s15, s19
  4fa8bc:	e1a0e00f 	mov	lr, pc
  4fa8c0:	e593f06c 	ldr	pc, [r3, #108]
  4fa8c4:	eddd7a6a 	flds	s15, [sp, #424]
  4fa8c8:	edd46a4b 	flds	s13, [r4, #300]
  4fa8cc:	ed1f7a25 	flds	s14, [pc, #-148]
  4fa8d0:	e1a00005 	mov	r0, r5
  4fa8d4:	e28d1f7e 	add	r1, sp, #504	; 0x1f8
  4fa8d8:	eec77aa9 	fdivs	s15, s15, s19
  4fa8dc:	ed8d8a7e 	fsts	s16, [sp, #504]
  4fa8e0:	ee266a87 	fmuls	s12, s13, s14
  4fa8e4:	edcd7a7f 	fsts	s15, [sp, #508]
  4fa8e8:	ee162a10 	fmrs	r2, s12
  4fa8ec:	eb11bddb 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4fa8f0:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  4fa8f4:	e59400b0 	ldr	r0, [r4, #176]
  4fa8f8:	eb11bbf9 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4fa8fc:	e59400b0 	ldr	r0, [r4, #176]
  4fa900:	eb11bc90 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4fa904:	ee786aa8 	fadds	s13, s17, s17
  4fa908:	ed1f7a33 	flds	s14, [pc, #-204]
  4fa90c:	ed847a42 	fsts	s14, [r4, #264]
  4fa910:	e59400b0 	ldr	r0, [r4, #176]
  4fa914:	e2841f42 	add	r1, r4, #264	; 0x108
  4fa918:	ed849a43 	fsts	s18, [r4, #268]
  4fa91c:	ed849a44 	fsts	s18, [r4, #272]
  4fa920:	ee667aa8 	fmuls	s15, s13, s17
  4fa924:	ee36ba8b 	fadds	s22, s13, s22
  4fa928:	ee777aa7 	fadds	s15, s15, s15
  4fa92c:	ee4b7a0b 	fmacs	s15, s22, s22
  4fa930:	ee277a87 	fmuls	s14, s15, s14
  4fa934:	eef27a08 	fconsts	s15, #40
  4fa938:	eec77a27 	fdivs	s15, s14, s15
  4fa93c:	edc47a45 	fsts	s15, [r4, #276]
  4fa940:	eb11bd00 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4fa944:	e51f1148 	ldr	r1, [pc, #-328]	; 4fa804 <_ZN8TrainCar10createBodyEv+0x43c>
  4fa948:	e3a03001 	mov	r3, #1	; 0x1
  4fa94c:	e3a00014 	mov	r0, #20	; 0x14
  4fa950:	e08f1001 	add	r1, pc, r1
  4fa954:	e3a02f45 	mov	r2, #276	; 0x114
  4fa958:	e59450b0 	ldr	r5, [r4, #176]
  4fa95c:	ebfa4652 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4fa960:	e3a03000 	mov	r3, #0	; 0x0
  4fa964:	ed809a02 	fsts	s18, [r0, #8]
  4fa968:	ed809a01 	fsts	s18, [r0, #4]
  4fa96c:	e5804000 	str	r4, [r0]
  4fa970:	e5803010 	str	r3, [r0, #16]
  4fa974:	e580300c 	str	r3, [r0, #12]
  4fa978:	e58500a4 	str	r0, [r5, #164]
  4fa97c:	e28ddf81 	add	sp, sp, #516	; 0x204
  4fa980:	ecbd8b10 	vldmia	sp!, {d8-d15}
  4fa984:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4fa988:	e51f0188 	ldr	r0, [pc, #-392]	; 4fa808 <_ZN8TrainCar10createBodyEv+0x440>
  4fa98c:	e3a010a6 	mov	r1, #166	; 0xa6
  4fa990:	e51f218c 	ldr	r2, [pc, #-396]	; 4fa80c <_ZN8TrainCar10createBodyEv+0x444>
  4fa994:	e51f318c 	ldr	r3, [pc, #-396]	; 4fa810 <_ZN8TrainCar10createBodyEv+0x448>
  4fa998:	e08f0000 	add	r0, pc, r0
  4fa99c:	e08f2002 	add	r2, pc, r2
  4fa9a0:	e08f3003 	add	r3, pc, r3
  4fa9a4:	ebf9da75 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fa9a8:	e5940024 	ldr	r0, [r4, #36]
  4fa9ac:	eafffea9 	b	4fa458 <_ZN8TrainCar10createBodyEv+0x90>
  4fa9b0:	e51f01a4 	ldr	r0, [pc, #-420]	; 4fa814 <_ZN8TrainCar10createBodyEv+0x44c>
  4fa9b4:	e3a010a6 	mov	r1, #166	; 0xa6
  4fa9b8:	e51f21a8 	ldr	r2, [pc, #-424]	; 4fa818 <_ZN8TrainCar10createBodyEv+0x450>
  4fa9bc:	e51f31a8 	ldr	r3, [pc, #-424]	; 4fa81c <_ZN8TrainCar10createBodyEv+0x454>
  4fa9c0:	e08f0000 	add	r0, pc, r0
  4fa9c4:	e08f2002 	add	r2, pc, r2
  4fa9c8:	e08f3003 	add	r3, pc, r3
  4fa9cc:	ebf9da6b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fa9d0:	e5940024 	ldr	r0, [r4, #36]
  4fa9d4:	eafffe92 	b	4fa424 <_ZN8TrainCar10createBodyEv+0x5c>
  4fa9d8:	e51f01c0 	ldr	r0, [pc, #-448]	; 4fa820 <_ZN8TrainCar10createBodyEv+0x458>
  4fa9dc:	e3a010a6 	mov	r1, #166	; 0xa6
  4fa9e0:	e51f21c4 	ldr	r2, [pc, #-452]	; 4fa824 <_ZN8TrainCar10createBodyEv+0x45c>
  4fa9e4:	e51f31c4 	ldr	r3, [pc, #-452]	; 4fa828 <_ZN8TrainCar10createBodyEv+0x460>
  4fa9e8:	e08f0000 	add	r0, pc, r0
  4fa9ec:	e08f2002 	add	r2, pc, r2
  4fa9f0:	e08f3003 	add	r3, pc, r3
  4fa9f4:	ebf9da61 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fa9f8:	e5943024 	ldr	r3, [r4, #36]
  4fa9fc:	eaffff91 	b	4fa848 <_ZN8TrainCar10createBodyEv+0x480>
  4faa00:	e51f01dc 	ldr	r0, [pc, #-476]	; 4fa82c <_ZN8TrainCar10createBodyEv+0x464>
  4faa04:	e3a010a6 	mov	r1, #166	; 0xa6
  4faa08:	e51f21e0 	ldr	r2, [pc, #-480]	; 4fa830 <_ZN8TrainCar10createBodyEv+0x468>
  4faa0c:	e51f31e0 	ldr	r3, [pc, #-480]	; 4fa834 <_ZN8TrainCar10createBodyEv+0x46c>
  4faa10:	e08f0000 	add	r0, pc, r0
  4faa14:	e08f2002 	add	r2, pc, r2
  4faa18:	e08f3003 	add	r3, pc, r3
  4faa1c:	ebf9da57 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4faa20:	e5943024 	ldr	r3, [r4, #36]
  4faa24:	eafffe90 	b	4fa46c <_ZN8TrainCar10createBodyEv+0xa4>
