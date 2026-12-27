/* _ZN16JumpParentMarker6UpdateEi
 * JumpParentMarker::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32161
 * Address: 0x004ae2dc  Size: 0x50c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32161
 * Status: analysis listing
 */

004ae2dc <_ZN16JumpParentMarker6UpdateEi>:
  4ae2dc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ae2e0:	e5903094 	ldr	r3, [r0, #148]
  4ae2e4:	e59f432c 	ldr	r4, [pc, #812]	; 4ae618 <_ZN16JumpParentMarker6UpdateEi+0x33c>
  4ae2e8:	e24dd044 	sub	sp, sp, #68	; 0x44
  4ae2ec:	e3530000 	cmp	r3, #0	; 0x0
  4ae2f0:	e1a05000 	mov	r5, r0
  4ae2f4:	e08f4004 	add	r4, pc, r4
  4ae2f8:	0a0000ab 	beq	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae2fc:	e59f3318 	ldr	r3, [pc, #792]	; 4ae61c <_ZN16JumpParentMarker6UpdateEi+0x340>
  4ae300:	e7943003 	ldr	r3, [r4, r3]
  4ae304:	e5d33000 	ldrb	r3, [r3]
  4ae308:	e3530000 	cmp	r3, #0	; 0x0
  4ae30c:	0a0000a6 	beq	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae310:	e59030b4 	ldr	r3, [r0, #180]
  4ae314:	e3530000 	cmp	r3, #0	; 0x0
  4ae318:	0a0000a5 	beq	4ae5b4 <_ZN16JumpParentMarker6UpdateEi+0x2d8>
  4ae31c:	e59f82fc 	ldr	r8, [pc, #764]	; 4ae620 <_ZN16JumpParentMarker6UpdateEi+0x344>
  4ae320:	e59f62fc 	ldr	r6, [pc, #764]	; 4ae624 <_ZN16JumpParentMarker6UpdateEi+0x348>
  4ae324:	e7943008 	ldr	r3, [r4, r8]
  4ae328:	edd37a00 	flds	s15, [r3]
  4ae32c:	ed9f7ab8 	flds	s14, [pc, #736]
  4ae330:	eef47ac7 	fcmpes	s15, s14
  4ae334:	eef1fa10 	fmstat
  4ae338:	da000005 	ble	4ae354 <_ZN16JumpParentMarker6UpdateEi+0x78>
  4ae33c:	e7943006 	ldr	r3, [r4, r6]
  4ae340:	eddf7ac1 	flds	s15, [pc, #772]
  4ae344:	e7942008 	ldr	r2, [r4, r8]
  4ae348:	edc27a00 	fsts	s15, [r2]
  4ae34c:	e3e02000 	mvn	r2, #0	; 0x0
  4ae350:	e5832000 	str	r2, [r3]
  4ae354:	e59f72cc 	ldr	r7, [pc, #716]	; 4ae628 <_ZN16JumpParentMarker6UpdateEi+0x34c>
  4ae358:	e30028b8 	movw	r2, #2232	; 0x8b8
  4ae35c:	e3a03000 	mov	r3, #0	; 0x0
  4ae360:	e794a007 	ldr	sl, [r4, r7]
  4ae364:	e59ac000 	ldr	ip, [sl]
  4ae368:	e18c00d2 	ldrd	r0, [ip, r2]
  4ae36c:	e3a02c01 	mov	r2, #256	; 0x100
  4ae370:	e1cd00f0 	strd	r0, [sp]
  4ae374:	e0000002 	and	r0, r0, r2
  4ae378:	e3500c01 	cmp	r0, #256	; 0x100
  4ae37c:	e0011003 	and	r1, r1, r3
  4ae380:	0a0000b2 	beq	4ae650 <_ZN16JumpParentMarker6UpdateEi+0x374>
  4ae384:	e7943006 	ldr	r3, [r4, r6]
  4ae388:	e5933000 	ldr	r3, [r3]
  4ae38c:	e59520b4 	ldr	r2, [r5, #180]
  4ae390:	e1520003 	cmp	r2, r3
  4ae394:	1a000084 	bne	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae398:	e59f328c 	ldr	r3, [pc, #652]	; 4ae62c <_ZN16JumpParentMarker6UpdateEi+0x350>
  4ae39c:	e58d3000 	str	r3, [sp]
  4ae3a0:	e7943003 	ldr	r3, [r4, r3]
  4ae3a4:	e5d33000 	ldrb	r3, [r3]
  4ae3a8:	e3530000 	cmp	r3, #0	; 0x0
  4ae3ac:	0a00003e 	beq	4ae4ac <_ZN16JumpParentMarker6UpdateEi+0x1d0>
  4ae3b0:	ebfb8a1a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4ae3b4:	e59f1274 	ldr	r1, [pc, #628]	; 4ae630 <_ZN16JumpParentMarker6UpdateEi+0x354>
  4ae3b8:	e3a02000 	mov	r2, #0	; 0x0
  4ae3bc:	e08f1001 	add	r1, pc, r1
  4ae3c0:	eb02a0db 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  4ae3c4:	e590301c 	ldr	r3, [r0, #28]
  4ae3c8:	e3530002 	cmp	r3, #2	; 0x2
  4ae3cc:	0a000076 	beq	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae3d0:	e5952098 	ldr	r2, [r5, #152]
  4ae3d4:	e3520002 	cmp	r2, #2	; 0x2
  4ae3d8:	da0000f6 	ble	4ae7b8 <_ZN16JumpParentMarker6UpdateEi+0x4dc>
  4ae3dc:	e3a08000 	mov	r8, #0	; 0x0
  4ae3e0:	e28d1014 	add	r1, sp, #20	; 0x14
  4ae3e4:	e3a0a040 	mov	sl, #64	; 0x40
  4ae3e8:	e1a0b008 	mov	fp, r8
  4ae3ec:	e58d100c 	str	r1, [sp, #12]
  4ae3f0:	ea000004 	b	4ae408 <_ZN16JumpParentMarker6UpdateEi+0x12c>
  4ae3f4:	e2888001 	add	r8, r8, #1	; 0x1
  4ae3f8:	e2423002 	sub	r3, r2, #2	; 0x2
  4ae3fc:	e1530008 	cmp	r3, r8
  4ae400:	e28aa020 	add	sl, sl, #32	; 0x20
  4ae404:	da0000c6 	ble	4ae724 <_ZN16JumpParentMarker6UpdateEi+0x448>
  4ae408:	e35b0000 	cmp	fp, #0	; 0x0
  4ae40c:	1afffff8 	bne	4ae3f4 <_ZN16JumpParentMarker6UpdateEi+0x118>
  4ae410:	e7943007 	ldr	r3, [r4, r7]
  4ae414:	e5952094 	ldr	r2, [r5, #148]
  4ae418:	e59d000c 	ldr	r0, [sp, #12]
  4ae41c:	e5933000 	ldr	r3, [r3]
  4ae420:	e792900a 	ldr	r9, [r2, sl]
  4ae424:	e1a01003 	mov	r1, r3
  4ae428:	e5933000 	ldr	r3, [r3]
  4ae42c:	e1a0e00f 	mov	lr, pc
  4ae430:	e593f06c 	ldr	pc, [r3, #108]
  4ae434:	eddd7a05 	flds	s15, [sp, #20]
  4ae438:	ed997a27 	flds	s14, [r9, #156]
  4ae43c:	eef47ac7 	fcmpes	s15, s14
  4ae440:	eef1fa10 	fmstat
  4ae444:	ba000070 	blt	4ae60c <_ZN16JumpParentMarker6UpdateEi+0x330>
  4ae448:	ed997a2a 	flds	s14, [r9, #168]
  4ae44c:	eef47ac7 	fcmpes	s15, s14
  4ae450:	eef1fa10 	fmstat
  4ae454:	8a00006c 	bhi	4ae60c <_ZN16JumpParentMarker6UpdateEi+0x330>
  4ae458:	eddd7a06 	flds	s15, [sp, #24]
  4ae45c:	ed997a28 	flds	s14, [r9, #160]
  4ae460:	eef47ac7 	fcmpes	s15, s14
  4ae464:	eef1fa10 	fmstat
  4ae468:	ba000067 	blt	4ae60c <_ZN16JumpParentMarker6UpdateEi+0x330>
  4ae46c:	ed997a2b 	flds	s14, [r9, #172]
  4ae470:	eef47ac7 	fcmpes	s15, s14
  4ae474:	eef1fa10 	fmstat
  4ae478:	8a000063 	bhi	4ae60c <_ZN16JumpParentMarker6UpdateEi+0x330>
  4ae47c:	eddd7a07 	flds	s15, [sp, #28]
  4ae480:	ed997a29 	flds	s14, [r9, #164]
  4ae484:	eef47ac7 	fcmpes	s15, s14
  4ae488:	eef1fa10 	fmstat
  4ae48c:	ba00005e 	blt	4ae60c <_ZN16JumpParentMarker6UpdateEi+0x330>
  4ae490:	ed997a2c 	flds	s14, [r9, #176]
  4ae494:	eef47ac7 	fcmpes	s15, s14
  4ae498:	eef1fa10 	fmstat
  4ae49c:	8a00005a 	bhi	4ae60c <_ZN16JumpParentMarker6UpdateEi+0x330>
  4ae4a0:	e5952098 	ldr	r2, [r5, #152]
  4ae4a4:	e3a0b001 	mov	fp, #1	; 0x1
  4ae4a8:	eaffffd1 	b	4ae3f4 <_ZN16JumpParentMarker6UpdateEi+0x118>
  4ae4ac:	e794a007 	ldr	sl, [r4, r7]
  4ae4b0:	e59a3000 	ldr	r3, [sl]
  4ae4b4:	e1a00003 	mov	r0, r3
  4ae4b8:	e5933000 	ldr	r3, [r3]
  4ae4bc:	e1a0e00f 	mov	lr, pc
  4ae4c0:	e593f140 	ldr	pc, [r3, #320]
  4ae4c4:	e2506000 	subs	r6, r0, #0	; 0x0
  4ae4c8:	0a000037 	beq	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae4cc:	eb05eb27 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4ae4d0:	e3500000 	cmp	r0, #0	; 0x0
  4ae4d4:	0a000034 	beq	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae4d8:	e5d66795 	ldrb	r6, [r6, #1941]
  4ae4dc:	e3560000 	cmp	r6, #0	; 0x0
  4ae4e0:	1a000031 	bne	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae4e4:	e5952094 	ldr	r2, [r5, #148]
  4ae4e8:	e28d7020 	add	r7, sp, #32	; 0x20
  4ae4ec:	e59a3000 	ldr	r3, [sl]
  4ae4f0:	e1a00007 	mov	r0, r7
  4ae4f4:	e592a020 	ldr	sl, [r2, #32]
  4ae4f8:	e1a01003 	mov	r1, r3
  4ae4fc:	e5933000 	ldr	r3, [r3]
  4ae500:	e28aa09c 	add	sl, sl, #156	; 0x9c
  4ae504:	e1a0e00f 	mov	lr, pc
  4ae508:	e593f06c 	ldr	pc, [r3, #108]
  4ae50c:	e1a0000a 	mov	r0, sl
  4ae510:	e1a01007 	mov	r1, r7
  4ae514:	eb0195f1 	bl	513ce0 <_ZNK6glitch4core8aabbox3dIfE13isPointInsideERKNS0_8vector3dIfEE>
  4ae518:	e3500000 	cmp	r0, #0	; 0x0
  4ae51c:	0a000022 	beq	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
  4ae520:	e5953094 	ldr	r3, [r5, #148]
  4ae524:	e59f1108 	ldr	r1, [pc, #264]	; 4ae634 <_ZN16JumpParentMarker6UpdateEi+0x358>
  4ae528:	e5932000 	ldr	r2, [r3]
  4ae52c:	e08f1001 	add	r1, pc, r1
  4ae530:	e59f3104 	ldr	r3, [pc, #260]	; 4ae63c <_ZN16JumpParentMarker6UpdateEi+0x360>
  4ae534:	e7940003 	ldr	r0, [r4, r3]
  4ae538:	eb04bffb 	bl	5de52c <_ZN17GameObjectManager9MakeAliasEPKcP11LevelObject>
  4ae53c:	ebfb89b7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4ae540:	e59f10f0 	ldr	r1, [pc, #240]	; 4ae638 <_ZN16JumpParentMarker6UpdateEi+0x35c>
  4ae544:	e1a02006 	mov	r2, r6
  4ae548:	e08f1001 	add	r1, pc, r1
  4ae54c:	eb02a078 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  4ae550:	e1a05000 	mov	r5, r0
  4ae554:	ebff544c 	bl	48368c <_ZN6Script3runEv>
  4ae558:	e1a00005 	mov	r0, r5
  4ae55c:	e1a01006 	mov	r1, r6
  4ae560:	ebff5333 	bl	483234 <_ZN6Script6updateEi>
  4ae564:	ebfb8928 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4ae568:	e5903008 	ldr	r3, [r0, #8]
  4ae56c:	e3530000 	cmp	r3, #0	; 0x0
  4ae570:	0a000002 	beq	4ae580 <_ZN16JumpParentMarker6UpdateEi+0x2a4>
  4ae574:	ebfb8924 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4ae578:	e5900008 	ldr	r0, [r0, #8]
  4ae57c:	eb0444a0 	bl	5bf804 <_ZN15CinematicLayout16RemoveSkipButtonEv>
  4ae580:	e7943008 	ldr	r3, [r4, r8]
  4ae584:	eddf7a30 	flds	s15, [pc, #192]
  4ae588:	edc37a00 	fsts	s15, [r3]
  4ae58c:	eef07a08 	fconsts	s15, #8
  4ae590:	e59d0000 	ldr	r0, [sp]
  4ae594:	e3a01001 	mov	r1, #1	; 0x1
  4ae598:	e59f30a8 	ldr	r3, [pc, #168]	; 4ae648 <_ZN16JumpParentMarker6UpdateEi+0x36c>
  4ae59c:	e7942000 	ldr	r2, [r4, r0]
  4ae5a0:	e7943003 	ldr	r3, [r4, r3]
  4ae5a4:	e5c21000 	strb	r1, [r2]
  4ae5a8:	edc37a00 	fsts	s15, [r3]
  4ae5ac:	e28dd044 	add	sp, sp, #68	; 0x44
  4ae5b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ae5b4:	e59f6068 	ldr	r6, [pc, #104]	; 4ae624 <_ZN16JumpParentMarker6UpdateEi+0x348>
  4ae5b8:	e7943006 	ldr	r3, [r4, r6]
  4ae5bc:	e5933000 	ldr	r3, [r3]
  4ae5c0:	e3730001 	cmn	r3, #1	; 0x1
  4ae5c4:	0a00000c 	beq	4ae5fc <_ZN16JumpParentMarker6UpdateEi+0x320>
  4ae5c8:	e59f305c 	ldr	r3, [pc, #92]	; 4ae62c <_ZN16JumpParentMarker6UpdateEi+0x350>
  4ae5cc:	e7943003 	ldr	r3, [r4, r3]
  4ae5d0:	e5d33000 	ldrb	r3, [r3]
  4ae5d4:	e3530000 	cmp	r3, #0	; 0x0
  4ae5d8:	1a000007 	bne	4ae5fc <_ZN16JumpParentMarker6UpdateEi+0x320>
  4ae5dc:	ee071a90 	fmsr	s15, r1
  4ae5e0:	eeb87ae7 	fsitos	s14, s15
  4ae5e4:	e59f8034 	ldr	r8, [pc, #52]	; 4ae620 <_ZN16JumpParentMarker6UpdateEi+0x344>
  4ae5e8:	e7943008 	ldr	r3, [r4, r8]
  4ae5ec:	edd37a00 	flds	s15, [r3]
  4ae5f0:	ee777a27 	fadds	s15, s14, s15
  4ae5f4:	edc37a00 	fsts	s15, [r3]
  4ae5f8:	eaffff4b 	b	4ae32c <_ZN16JumpParentMarker6UpdateEi+0x50>
  4ae5fc:	e59f801c 	ldr	r8, [pc, #28]	; 4ae620 <_ZN16JumpParentMarker6UpdateEi+0x344>
  4ae600:	e7943008 	ldr	r3, [r4, r8]
  4ae604:	edd37a00 	flds	s15, [r3]
  4ae608:	eaffff47 	b	4ae32c <_ZN16JumpParentMarker6UpdateEi+0x50>
  4ae60c:	e5952098 	ldr	r2, [r5, #152]
  4ae610:	eaffff77 	b	4ae3f4 <_ZN16JumpParentMarker6UpdateEi+0x118>
  4ae614:	459c4000 	.word	0x459c4000
  4ae618:	009d71b0 	.word	0x009d71b0
  4ae61c:	00001a74 	.word	0x00001a74
  4ae620:	00001474 	.word	0x00001474
  4ae624:	00000b08 	.word	0x00000b08
  4ae628:	00003748 	.word	0x00003748
  4ae62c:	00001740 	.word	0x00001740
  4ae630:	0088ca14 	.word	0x0088ca14
  4ae634:	0088c890 	.word	0x0088c890
  4ae638:	0088c888 	.word	0x0088c888
  4ae63c:	00003600 	.word	0x00003600
  4ae640:	00002cac 	.word	0x00002cac
  4ae644:	00001670 	.word	0x00001670
  4ae648:	000015d8 	.word	0x000015d8
  4ae64c:	00000000 	.word	0x00000000
  4ae650:	e3510000 	cmp	r1, #0	; 0x0
  4ae654:	1affff4a 	bne	4ae384 <_ZN16JumpParentMarker6UpdateEi+0xa8>
  4ae658:	e1cd00d0 	ldrd	r0, [sp]
  4ae65c:	e3a02502 	mov	r2, #8388608	; 0x800000
  4ae660:	e3a03000 	mov	r3, #0	; 0x0
  4ae664:	e0000002 	and	r0, r0, r2
  4ae668:	e0011003 	and	r1, r1, r3
  4ae66c:	e3500502 	cmp	r0, #8388608	; 0x800000
  4ae670:	1affff43 	bne	4ae384 <_ZN16JumpParentMarker6UpdateEi+0xa8>
  4ae674:	e3510000 	cmp	r1, #0	; 0x0
  4ae678:	1affff41 	bne	4ae384 <_ZN16JumpParentMarker6UpdateEi+0xa8>
  4ae67c:	e59c3000 	ldr	r3, [ip]
  4ae680:	e1a0000c 	mov	r0, ip
  4ae684:	e1a0e00f 	mov	lr, pc
  4ae688:	e593f140 	ldr	pc, [r3, #320]
  4ae68c:	e51f3058 	ldr	r3, [pc, #-88]	; 4ae63c <_ZN16JumpParentMarker6UpdateEi+0x360>
  4ae690:	e7943003 	ldr	r3, [r4, r3]
  4ae694:	e5933010 	ldr	r3, [r3, #16]
  4ae698:	e5902050 	ldr	r2, [r0, #80]
  4ae69c:	e1a01302 	lsl	r1, r2, #6
  4ae6a0:	e0412182 	sub	r2, r1, r2, lsl #3
  4ae6a4:	e0833002 	add	r3, r3, r2
  4ae6a8:	e5933010 	ldr	r3, [r3, #16]
  4ae6ac:	e3530007 	cmp	r3, #7	; 0x7
  4ae6b0:	0affff33 	beq	4ae384 <_ZN16JumpParentMarker6UpdateEi+0xa8>
  4ae6b4:	e59a3000 	ldr	r3, [sl]
  4ae6b8:	e1a00003 	mov	r0, r3
  4ae6bc:	e5933000 	ldr	r3, [r3]
  4ae6c0:	e1a0e00f 	mov	lr, pc
  4ae6c4:	e593f140 	ldr	pc, [r3, #320]
  4ae6c8:	e5900050 	ldr	r0, [r0, #80]
  4ae6cc:	eb04b0c0 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  4ae6d0:	e3500000 	cmp	r0, #0	; 0x0
  4ae6d4:	1affff2a 	bne	4ae384 <_ZN16JumpParentMarker6UpdateEi+0xa8>
  4ae6d8:	e59a3000 	ldr	r3, [sl]
  4ae6dc:	e28da02c 	add	sl, sp, #44	; 0x2c
  4ae6e0:	e1a0000a 	mov	r0, sl
  4ae6e4:	e1a01003 	mov	r1, r3
  4ae6e8:	e5933000 	ldr	r3, [r3]
  4ae6ec:	e1a0e00f 	mov	lr, pc
  4ae6f0:	e593f06c 	ldr	pc, [r3, #108]
  4ae6f4:	e1a0100a 	mov	r1, sl
  4ae6f8:	e285009c 	add	r0, r5, #156	; 0x9c
  4ae6fc:	eb019577 	bl	513ce0 <_ZNK6glitch4core8aabbox3dIfE13isPointInsideERKNS0_8vector3dIfEE>
  4ae700:	e3500000 	cmp	r0, #0	; 0x0
  4ae704:	0affff1e 	beq	4ae384 <_ZN16JumpParentMarker6UpdateEi+0xa8>
  4ae708:	e59530b4 	ldr	r3, [r5, #180]
  4ae70c:	ed5f7a32 	flds	s15, [pc, #-200]
  4ae710:	e7942006 	ldr	r2, [r4, r6]
  4ae714:	e7941008 	ldr	r1, [r4, r8]
  4ae718:	edc17a00 	fsts	s15, [r1]
  4ae71c:	e5823000 	str	r3, [r2]
  4ae720:	eaffff19 	b	4ae38c <_ZN16JumpParentMarker6UpdateEi+0xb0>
  4ae724:	e35b0000 	cmp	fp, #0	; 0x0
  4ae728:	0a000022 	beq	4ae7b8 <_ZN16JumpParentMarker6UpdateEi+0x4dc>
  4ae72c:	e7943007 	ldr	r3, [r4, r7]
  4ae730:	e51f70f8 	ldr	r7, [pc, #-248]	; 4ae640 <_ZN16JumpParentMarker6UpdateEi+0x364>
  4ae734:	e5930000 	ldr	r0, [r3]
  4ae738:	eb001c97 	bl	4b599c <_ZN6Player12jumpFinishedEv>
  4ae73c:	e7942007 	ldr	r2, [r4, r7]
  4ae740:	e59530b4 	ldr	r3, [r5, #180]
  4ae744:	e5922000 	ldr	r2, [r2]
  4ae748:	e7d23003 	ldrb	r3, [r2, r3]
  4ae74c:	e3530000 	cmp	r3, #0	; 0x0
  4ae750:	1a000018 	bne	4ae7b8 <_ZN16JumpParentMarker6UpdateEi+0x4dc>
  4ae754:	ebfb88ac 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4ae758:	e5903004 	ldr	r3, [r0, #4]
  4ae75c:	e3530000 	cmp	r3, #0	; 0x0
  4ae760:	0a000003 	beq	4ae774 <_ZN16JumpParentMarker6UpdateEi+0x498>
  4ae764:	ebfb88a8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4ae768:	e3031241 	movw	r1, #12865	; 0x3241
  4ae76c:	e5900004 	ldr	r0, [r0, #4]
  4ae770:	eb043db6 	bl	5bde50 <_ZN16InGameTextLayout18setInGameTextStuntEi>
  4ae774:	e28d8038 	add	r8, sp, #56	; 0x38
  4ae778:	e1a00008 	mov	r0, r8
  4ae77c:	ebfea35f 	bl	457500 <_ZN8SaveGameC1Ev>
  4ae780:	ebfeb711 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  4ae784:	e1a01000 	mov	r1, r0
  4ae788:	e1a00008 	mov	r0, r8
  4ae78c:	ebfea3b5 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  4ae790:	e7942007 	ldr	r2, [r4, r7]
  4ae794:	e59530b4 	ldr	r3, [r5, #180]
  4ae798:	e51f115c 	ldr	r1, [pc, #-348]	; 4ae644 <_ZN16JumpParentMarker6UpdateEi+0x368>
  4ae79c:	e5922000 	ldr	r2, [r2]
  4ae7a0:	e7940001 	ldr	r0, [r4, r1]
  4ae7a4:	e3a01001 	mov	r1, #1	; 0x1
  4ae7a8:	e7c21003 	strb	r1, [r2, r3]
  4ae7ac:	ebfec71c 	bl	460424 <_ZN18AchievementManager11recordStuntEv>
  4ae7b0:	e1a00008 	mov	r0, r8
  4ae7b4:	ebfea36c 	bl	45756c <_ZN8SaveGameD1Ev>
  4ae7b8:	eef77a00 	fconsts	s15, #112
  4ae7bc:	e59d3000 	ldr	r3, [sp]
  4ae7c0:	e3a01000 	mov	r1, #0	; 0x0
  4ae7c4:	e7942003 	ldr	r2, [r4, r3]
  4ae7c8:	e7943006 	ldr	r3, [r4, r6]
  4ae7cc:	e5c21000 	strb	r1, [r2]
  4ae7d0:	e3e02000 	mvn	r2, #0	; 0x0
  4ae7d4:	e5832000 	str	r2, [r3]
  4ae7d8:	e51f3198 	ldr	r3, [pc, #-408]	; 4ae648 <_ZN16JumpParentMarker6UpdateEi+0x36c>
  4ae7dc:	e7943003 	ldr	r3, [r4, r3]
  4ae7e0:	edc37a00 	fsts	s15, [r3]
  4ae7e4:	eaffff70 	b	4ae5ac <_ZN16JumpParentMarker6UpdateEi+0x2d0>
