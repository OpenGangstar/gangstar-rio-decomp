/* _ZN4Race8evaluateEv
 * Race::evaluate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30479
 * Address: 0x0048028c  Size: 0x6b0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30479
 * Status: analysis listing
 */

0048028c <_ZN4Race8evaluateEv>:
  48028c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  480290:	ed2d8b02 	vstmdb	sp!, {d8}
  480294:	e59f4634 	ldr	r4, [pc, #1588]	; 4808d0 <_ZN4Race8evaluateEv+0x644>
  480298:	e59f6634 	ldr	r6, [pc, #1588]	; 4808d4 <_ZN4Race8evaluateEv+0x648>
  48029c:	e24dd0c4 	sub	sp, sp, #196	; 0xc4
  4802a0:	e08f4004 	add	r4, pc, r4
  4802a4:	e590300c 	ldr	r3, [r0, #12]
  4802a8:	e1a05000 	mov	r5, r0
  4802ac:	e7942006 	ldr	r2, [r4, r6]
  4802b0:	e3530000 	cmp	r3, #0	; 0x0
  4802b4:	e5922000 	ldr	r2, [r2]
  4802b8:	e58d20bc 	str	r2, [sp, #188]
  4802bc:	da000088 	ble	4804e4 <_ZN4Race8evaluateEv+0x258>
  4802c0:	e59fb610 	ldr	fp, [pc, #1552]	; 4808d8 <_ZN4Race8evaluateEv+0x64c>
  4802c4:	e3a07000 	mov	r7, #0	; 0x0
  4802c8:	e2808018 	add	r8, r0, #24	; 0x18
  4802cc:	e1a0a007 	mov	sl, r7
  4802d0:	e28d20a0 	add	r2, sp, #160	; 0xa0
  4802d4:	e58d2008 	str	r2, [sp, #8]
  4802d8:	e794900b 	ldr	r9, [r4, fp]
  4802dc:	e28d2094 	add	r2, sp, #148	; 0x94
  4802e0:	e58d200c 	str	r2, [sp, #12]
  4802e4:	e28d2088 	add	r2, sp, #136	; 0x88
  4802e8:	e58d2010 	str	r2, [sp, #16]
  4802ec:	e28d207c 	add	r2, sp, #124	; 0x7c
  4802f0:	e58d2014 	str	r2, [sp, #20]
  4802f4:	e5992000 	ldr	r2, [r9]
  4802f8:	e4981004 	ldr	r1, [r8], #4
  4802fc:	e59208d4 	ldr	r0, [r2, #2260]
  480300:	e59118d4 	ldr	r1, [r1, #2260]
  480304:	e1500001 	cmp	r0, r1
  480308:	aa000040 	bge	480410 <_ZN4Race8evaluateEv+0x184>
  48030c:	e28aa001 	add	sl, sl, #1	; 0x1
  480310:	e2877001 	add	r7, r7, #1	; 0x1
  480314:	e1570003 	cmp	r7, r3
  480318:	bafffff5 	blt	4802f4 <_ZN4Race8evaluateEv+0x68>
  48031c:	e28a2001 	add	r2, sl, #1	; 0x1
  480320:	e59f15b4 	ldr	r1, [pc, #1460]	; 4808dc <_ZN4Race8evaluateEv+0x650>
  480324:	e28d70ac 	add	r7, sp, #172	; 0xac
  480328:	e2833001 	add	r3, r3, #1	; 0x1
  48032c:	e1a00007 	mov	r0, r7
  480330:	e08f1001 	add	r1, pc, r1
  480334:	ebfbc3b4 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  480338:	ebfc41b3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48033c:	e5903004 	ldr	r3, [r0, #4]
  480340:	e3530000 	cmp	r3, #0	; 0x0
  480344:	0a000003 	beq	480358 <_ZN4Race8evaluateEv+0xcc>
  480348:	ebfc41af 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  48034c:	e1a01007 	mov	r1, r7
  480350:	e5900004 	ldr	r0, [r0, #4]
  480354:	eb04f58f 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  480358:	e794700b 	ldr	r7, [r4, fp]
  48035c:	e5973000 	ldr	r3, [r7]
  480360:	e5931914 	ldr	r1, [r3, #2324]
  480364:	e3510000 	cmp	r1, #0	; 0x0
  480368:	0a000018 	beq	4803d0 <_ZN4Race8evaluateEv+0x144>
  48036c:	e5952004 	ldr	r2, [r5, #4]
  480370:	e3520000 	cmp	r2, #0	; 0x0
  480374:	0a000015 	beq	4803d0 <_ZN4Race8evaluateEv+0x144>
  480378:	e59100a4 	ldr	r0, [r1, #164]
  48037c:	e59110a8 	ldr	r1, [r1, #168]
  480380:	e593c924 	ldr	ip, [r3, #2340]
  480384:	e0601001 	rsb	r1, r0, r1
  480388:	e1a01141 	asr	r1, r1, #2
  48038c:	e0810101 	add	r0, r1, r1, lsl #2
  480390:	e0800200 	add	r0, r0, r0, lsl #4
  480394:	e0800400 	add	r0, r0, r0, lsl #8
  480398:	e0800800 	add	r0, r0, r0, lsl #16
  48039c:	e0811080 	add	r1, r1, r0, lsl #1
  4803a0:	e15c0001 	cmp	ip, r1
  4803a4:	0a000051 	beq	4804f0 <_ZN4Race8evaluateEv+0x264>
  4803a8:	e1a00003 	mov	r0, r3
  4803ac:	e5933000 	ldr	r3, [r3]
  4803b0:	e5928088 	ldr	r8, [r2, #136]
  4803b4:	e1a0e00f 	mov	lr, pc
  4803b8:	e593f140 	ldr	pc, [r3, #320]
  4803bc:	e2503000 	subs	r3, r0, #0	; 0x0
  4803c0:	0a000002 	beq	4803d0 <_ZN4Race8evaluateEv+0x144>
  4803c4:	e5952010 	ldr	r2, [r5, #16]
  4803c8:	e3520000 	cmp	r2, #0	; 0x0
  4803cc:	da000052 	ble	48051c <_ZN4Race8evaluateEv+0x290>
  4803d0:	e3a02003 	mov	r2, #3	; 0x3
  4803d4:	e5852014 	str	r2, [r5, #20]
  4803d8:	e59f2500 	ldr	r2, [pc, #1280]	; 4808e0 <_ZN4Race8evaluateEv+0x654>
  4803dc:	e3a03000 	mov	r3, #0	; 0x0
  4803e0:	e1a00003 	mov	r0, r3
  4803e4:	e5853010 	str	r3, [r5, #16]
  4803e8:	e7942002 	ldr	r2, [r4, r2]
  4803ec:	e5c23000 	strb	r3, [r2]
  4803f0:	e7943006 	ldr	r3, [r4, r6]
  4803f4:	e59d20bc 	ldr	r2, [sp, #188]
  4803f8:	e5933000 	ldr	r3, [r3]
  4803fc:	e1520003 	cmp	r2, r3
  480400:	1a00014c 	bne	480938 <_ZN4Race8evaluateEv+0x6ac>
  480404:	e28dd0c4 	add	sp, sp, #196	; 0xc4
  480408:	ecbd8b02 	vldmia	sp!, {d8}
  48040c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  480410:	e1a01002 	mov	r1, r2
  480414:	e5923000 	ldr	r3, [r2]
  480418:	e59d0008 	ldr	r0, [sp, #8]
  48041c:	e1a0e00f 	mov	lr, pc
  480420:	e593f06c 	ldr	pc, [r3, #108]
  480424:	e5953004 	ldr	r3, [r5, #4]
  480428:	e59d000c 	ldr	r0, [sp, #12]
  48042c:	e1a01003 	mov	r1, r3
  480430:	e5933000 	ldr	r3, [r3]
  480434:	e1a0e00f 	mov	lr, pc
  480438:	e593f06c 	ldr	pc, [r3, #108]
  48043c:	ed9d7a29 	flds	s14, [sp, #164]
  480440:	eddd7a26 	flds	s15, [sp, #152]
  480444:	ee777a67 	fsubs	s15, s14, s15
  480448:	ed9d7a28 	flds	s14, [sp, #160]
  48044c:	e5183004 	ldr	r3, [r8, #-4]
  480450:	e59d0010 	ldr	r0, [sp, #16]
  480454:	e1a01003 	mov	r1, r3
  480458:	e5933000 	ldr	r3, [r3]
  48045c:	ee278aa7 	fmuls	s16, s15, s15
  480460:	eddd7a25 	flds	s15, [sp, #148]
  480464:	ee777a67 	fsubs	s15, s14, s15
  480468:	ed9d7a2a 	flds	s14, [sp, #168]
  48046c:	ee078aa7 	fmacs	s16, s15, s15
  480470:	eddd7a27 	flds	s15, [sp, #156]
  480474:	ee777a67 	fsubs	s15, s14, s15
  480478:	ee078aa7 	fmacs	s16, s15, s15
  48047c:	e1a0e00f 	mov	lr, pc
  480480:	e593f06c 	ldr	pc, [r3, #108]
  480484:	e5953004 	ldr	r3, [r5, #4]
  480488:	e59d0014 	ldr	r0, [sp, #20]
  48048c:	e1a01003 	mov	r1, r3
  480490:	e5933000 	ldr	r3, [r3]
  480494:	e1a0e00f 	mov	lr, pc
  480498:	e593f06c 	ldr	pc, [r3, #108]
  48049c:	ed9d7a23 	flds	s14, [sp, #140]
  4804a0:	eddd7a20 	flds	s15, [sp, #128]
  4804a4:	eddd6a22 	flds	s13, [sp, #136]
  4804a8:	ee777a67 	fsubs	s15, s14, s15
  4804ac:	ed9d7a1f 	flds	s14, [sp, #124]
  4804b0:	ee677aa7 	fmuls	s15, s15, s15
  4804b4:	ee367ac7 	fsubs	s14, s13, s14
  4804b8:	eddd6a24 	flds	s13, [sp, #144]
  4804bc:	ee477a07 	fmacs	s15, s14, s14
  4804c0:	ed9d7a21 	flds	s14, [sp, #132]
  4804c4:	ee367ac7 	fsubs	s14, s13, s14
  4804c8:	ee477a07 	fmacs	s15, s14, s14
  4804cc:	eeb48ae7 	fcmpes	s16, s15
  4804d0:	eef1fa10 	fmstat
  4804d4:	d595300c 	ldrle	r3, [r5, #12]
  4804d8:	daffff8c 	ble	480310 <_ZN4Race8evaluateEv+0x84>
  4804dc:	e595300c 	ldr	r3, [r5, #12]
  4804e0:	eaffff89 	b	48030c <_ZN4Race8evaluateEv+0x80>
  4804e4:	e3a02001 	mov	r2, #1	; 0x1
  4804e8:	e59fb3e8 	ldr	fp, [pc, #1000]	; 4808d8 <_ZN4Race8evaluateEv+0x64c>
  4804ec:	eaffff8b 	b	480320 <_ZN4Race8evaluateEv+0x94>
  4804f0:	e3a02003 	mov	r2, #3	; 0x3
  4804f4:	e5852014 	str	r2, [r5, #20]
  4804f8:	e59f23e0 	ldr	r2, [pc, #992]	; 4808e0 <_ZN4Race8evaluateEv+0x654>
  4804fc:	e3a03000 	mov	r3, #0	; 0x0
  480500:	e5951010 	ldr	r1, [r5, #16]
  480504:	e1a00003 	mov	r0, r3
  480508:	e7942002 	ldr	r2, [r4, r2]
  48050c:	e2811001 	add	r1, r1, #1	; 0x1
  480510:	e5851010 	str	r1, [r5, #16]
  480514:	e5c23000 	strb	r3, [r2]
  480518:	eaffffb4 	b	4803f0 <_ZN4Race8evaluateEv+0x164>
  48051c:	e28da070 	add	sl, sp, #112	; 0x70
  480520:	e1a01003 	mov	r1, r3
  480524:	e1a0000a 	mov	r0, sl
  480528:	e5933000 	ldr	r3, [r3]
  48052c:	e1a0e00f 	mov	lr, pc
  480530:	e593f06c 	ldr	pc, [r3, #108]
  480534:	e5953004 	ldr	r3, [r5, #4]
  480538:	e28d9064 	add	r9, sp, #100	; 0x64
  48053c:	ed9f8ae2 	flds	s16, [pc, #904]
  480540:	e1a01003 	mov	r1, r3
  480544:	ed8d8a1e 	fsts	s16, [sp, #120]
  480548:	e1a00009 	mov	r0, r9
  48054c:	e5933000 	ldr	r3, [r3]
  480550:	e1a0e00f 	mov	lr, pc
  480554:	e593f06c 	ldr	pc, [r3, #108]
  480558:	e5973000 	ldr	r3, [r7]
  48055c:	e1a0000a 	mov	r0, sl
  480560:	e1a01009 	mov	r1, r9
  480564:	e0080898 	mul	r8, r8, r8
  480568:	ed8d8a1b 	fsts	s16, [sp, #108]
  48056c:	ee088a90 	fmsr	s17, r8
  480570:	e5938924 	ldr	r8, [r3, #2340]
  480574:	ebfdd215 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  480578:	eef88ae8 	fsitos	s17, s17
  48057c:	ee070a90 	fmsr	s15, r0
  480580:	eef48a67 	fcmps	s17, s15
  480584:	eef1fa10 	fmstat
  480588:	da00002a 	ble	480638 <_ZN4Race8evaluateEv+0x3ac>
  48058c:	e5973000 	ldr	r3, [r7]
  480590:	e59328d8 	ldr	r2, [r3, #2264]
  480594:	e1580002 	cmp	r8, r2
  480598:	0a000005 	beq	4805b4 <_ZN4Race8evaluateEv+0x328>
  48059c:	e58388d8 	str	r8, [r3, #2264]
  4805a0:	e5973000 	ldr	r3, [r7]
  4805a4:	e59328d4 	ldr	r2, [r3, #2260]
  4805a8:	e2822001 	add	r2, r2, #1	; 0x1
  4805ac:	e58328d4 	str	r2, [r3, #2260]
  4805b0:	e5973000 	ldr	r3, [r7]
  4805b4:	e794700b 	ldr	r7, [r4, fp]
  4805b8:	e5932924 	ldr	r2, [r3, #2340]
  4805bc:	e2822001 	add	r2, r2, #1	; 0x1
  4805c0:	e5832924 	str	r2, [r3, #2340]
  4805c4:	e5973000 	ldr	r3, [r7]
  4805c8:	e5930914 	ldr	r0, [r3, #2324]
  4805cc:	e5938924 	ldr	r8, [r3, #2340]
  4805d0:	ebff5496 	bl	455830 <_ZNK4Path7getSizeEv>
  4805d4:	e2400001 	sub	r0, r0, #1	; 0x1
  4805d8:	e1500008 	cmp	r0, r8
  4805dc:	da000081 	ble	4807e8 <_ZN4Race8evaluateEv+0x55c>
  4805e0:	e5973000 	ldr	r3, [r7]
  4805e4:	e28da058 	add	sl, sp, #88	; 0x58
  4805e8:	eddf7ab7 	flds	s15, [pc, #732]
  4805ec:	e1a0200a 	mov	r2, sl
  4805f0:	edcd7a18 	fsts	s15, [sp, #96]
  4805f4:	edcd7a16 	fsts	s15, [sp, #88]
  4805f8:	edcd7a17 	fsts	s15, [sp, #92]
  4805fc:	e5931924 	ldr	r1, [r3, #2340]
  480600:	e5930914 	ldr	r0, [r3, #2324]
  480604:	eb00ba28 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  480608:	e3500000 	cmp	r0, #0	; 0x0
  48060c:	1a0000b6 	bne	4808ec <_ZN4Race8evaluateEv+0x660>
  480610:	ebfc41c6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  480614:	e59f22c8 	ldr	r2, [pc, #712]	; 4808e4 <_ZN4Race8evaluateEv+0x658>
  480618:	e28d7018 	add	r7, sp, #24	; 0x18
  48061c:	e3a03000 	mov	r3, #0	; 0x0
  480620:	e08f2002 	add	r2, pc, r2
  480624:	e1a01000 	mov	r1, r0
  480628:	e1a00007 	mov	r0, r7
  48062c:	eb00791a 	bl	49ea9c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xffc>
  480630:	e1a00007 	mov	r0, r7
  480634:	eb12606f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  480638:	e595300c 	ldr	r3, [r5, #12]
  48063c:	e3530000 	cmp	r3, #0	; 0x0
  480640:	da00003e 	ble	480740 <_ZN4Race8evaluateEv+0x4b4>
  480644:	e28d3040 	add	r3, sp, #64	; 0x40
  480648:	e58d600c 	str	r6, [sp, #12]
  48064c:	e3a08000 	mov	r8, #0	; 0x0
  480650:	e2857018 	add	r7, r5, #24	; 0x18
  480654:	e28da058 	add	sl, sp, #88	; 0x58
  480658:	e1a06003 	mov	r6, r3
  48065c:	e28d204c 	add	r2, sp, #76	; 0x4c
  480660:	ed9f8a99 	flds	s16, [pc, #612]
  480664:	e58d2008 	str	r2, [sp, #8]
  480668:	e4973004 	ldr	r3, [r7], #4
  48066c:	e5932914 	ldr	r2, [r3, #2324]
  480670:	e3520000 	cmp	r2, #0	; 0x0
  480674:	0a000050 	beq	4807bc <_ZN4Race8evaluateEv+0x530>
  480678:	e1a00003 	mov	r0, r3
  48067c:	eb044bd1 	bl	5935c8 <_ZNK9Character21hasReachedDestinationEv>
  480680:	e3500000 	cmp	r0, #0	; 0x0
  480684:	1a000044 	bne	48079c <_ZN4Race8evaluateEv+0x510>
  480688:	e794900b 	ldr	r9, [r4, fp]
  48068c:	ed8d8a16 	fsts	s16, [sp, #88]
  480690:	ed8d8a17 	fsts	s16, [sp, #92]
  480694:	ed8d8a18 	fsts	s16, [sp, #96]
  480698:	e5173004 	ldr	r3, [r7, #-4]
  48069c:	e5992000 	ldr	r2, [r9]
  4806a0:	e59338d8 	ldr	r3, [r3, #2264]
  4806a4:	e5920914 	ldr	r0, [r2, #2324]
  4806a8:	e58d3004 	str	r3, [sp, #4]
  4806ac:	ebff545f 	bl	455830 <_ZNK4Path7getSizeEv>
  4806b0:	e59d3004 	ldr	r3, [sp, #4]
  4806b4:	e1500003 	cmp	r0, r3
  4806b8:	0a000022 	beq	480748 <_ZN4Race8evaluateEv+0x4bc>
  4806bc:	e5171004 	ldr	r1, [r7, #-4]
  4806c0:	e1a0200a 	mov	r2, sl
  4806c4:	e5993000 	ldr	r3, [r9]
  4806c8:	e59118d8 	ldr	r1, [r1, #2264]
  4806cc:	e5930914 	ldr	r0, [r3, #2324]
  4806d0:	e2811001 	add	r1, r1, #1	; 0x1
  4806d4:	eb00b9f4 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4806d8:	e5173004 	ldr	r3, [r7, #-4]
  4806dc:	e1a00006 	mov	r0, r6
  4806e0:	e1a01003 	mov	r1, r3
  4806e4:	e5933000 	ldr	r3, [r3]
  4806e8:	e1a0e00f 	mov	lr, pc
  4806ec:	e593f06c 	ldr	pc, [r3, #108]
  4806f0:	e1a00006 	mov	r0, r6
  4806f4:	e1a0100a 	mov	r1, sl
  4806f8:	ebfdd1b4 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4806fc:	ee070a90 	fmsr	s15, r0
  480700:	eef48a67 	fcmps	s17, s15
  480704:	eef1fa10 	fmstat
  480708:	da000007 	ble	48072c <_ZN4Race8evaluateEv+0x4a0>
  48070c:	e5173004 	ldr	r3, [r7, #-4]
  480710:	e59328d8 	ldr	r2, [r3, #2264]
  480714:	e2822001 	add	r2, r2, #1	; 0x1
  480718:	e58328d8 	str	r2, [r3, #2264]
  48071c:	e5173004 	ldr	r3, [r7, #-4]
  480720:	e59328d4 	ldr	r2, [r3, #2260]
  480724:	e2822001 	add	r2, r2, #1	; 0x1
  480728:	e58328d4 	str	r2, [r3, #2260]
  48072c:	e595300c 	ldr	r3, [r5, #12]
  480730:	e2888001 	add	r8, r8, #1	; 0x1
  480734:	e1530008 	cmp	r3, r8
  480738:	caffffca 	bgt	480668 <_ZN4Race8evaluateEv+0x3dc>
  48073c:	e59d600c 	ldr	r6, [sp, #12]
  480740:	e3a00001 	mov	r0, #1	; 0x1
  480744:	eaffff29 	b	4803f0 <_ZN4Race8evaluateEv+0x164>
  480748:	e5993000 	ldr	r3, [r9]
  48074c:	e1a0200a 	mov	r2, sl
  480750:	e3a01000 	mov	r1, #0	; 0x0
  480754:	e5930914 	ldr	r0, [r3, #2324]
  480758:	eb00b9d3 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  48075c:	e5173004 	ldr	r3, [r7, #-4]
  480760:	e59d0008 	ldr	r0, [sp, #8]
  480764:	e1a01003 	mov	r1, r3
  480768:	e5933000 	ldr	r3, [r3]
  48076c:	e1a0e00f 	mov	lr, pc
  480770:	e593f06c 	ldr	pc, [r3, #108]
  480774:	e59d0008 	ldr	r0, [sp, #8]
  480778:	e1a0100a 	mov	r1, sl
  48077c:	ebfdd193 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  480780:	ee070a90 	fmsr	s15, r0
  480784:	eef48a67 	fcmps	s17, s15
  480788:	eef1fa10 	fmstat
  48078c:	daffffe6 	ble	48072c <_ZN4Race8evaluateEv+0x4a0>
  480790:	e5173004 	ldr	r3, [r7, #-4]
  480794:	e3a02000 	mov	r2, #0	; 0x0
  480798:	eaffffde 	b	480718 <_ZN4Race8evaluateEv+0x48c>
  48079c:	e5170004 	ldr	r0, [r7, #-4]
  4807a0:	eb03a564 	bl	569d38 <_ZNK9Character15hasNextWaypointEv>
  4807a4:	e3500000 	cmp	r0, #0	; 0x0
  4807a8:	1affffb6 	bne	480688 <_ZN4Race8evaluateEv+0x3fc>
  4807ac:	e5953010 	ldr	r3, [r5, #16]
  4807b0:	e2833001 	add	r3, r3, #1	; 0x1
  4807b4:	e5853010 	str	r3, [r5, #16]
  4807b8:	eaffffb2 	b	480688 <_ZN4Race8evaluateEv+0x3fc>
  4807bc:	e1a00003 	mov	r0, r3
  4807c0:	e5933000 	ldr	r3, [r3]
  4807c4:	e1a0e00f 	mov	lr, pc
  4807c8:	e593f098 	ldr	pc, [r3, #152]
  4807cc:	e3500000 	cmp	r0, #0	; 0x0
  4807d0:	1affffac 	bne	480688 <_ZN4Race8evaluateEv+0x3fc>
  4807d4:	e5170004 	ldr	r0, [r7, #-4]
  4807d8:	ebfd2e85 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4807dc:	e3500000 	cmp	r0, #0	; 0x0
  4807e0:	0affffa8 	beq	480688 <_ZN4Race8evaluateEv+0x3fc>
  4807e4:	eafffff0 	b	4807ac <_ZN4Race8evaluateEv+0x520>
  4807e8:	e5973000 	ldr	r3, [r7]
  4807ec:	e5930914 	ldr	r0, [r3, #2324]
  4807f0:	e5938924 	ldr	r8, [r3, #2340]
  4807f4:	ebff540d 	bl	455830 <_ZNK4Path7getSizeEv>
  4807f8:	e2400001 	sub	r0, r0, #1	; 0x1
  4807fc:	e1500008 	cmp	r0, r8
  480800:	1affff82 	bne	480610 <_ZN4Race8evaluateEv+0x384>
  480804:	e5973000 	ldr	r3, [r7]
  480808:	e28da058 	add	sl, sp, #88	; 0x58
  48080c:	eddf7a2e 	flds	s15, [pc, #184]
  480810:	e1a0200a 	mov	r2, sl
  480814:	edcd7a18 	fsts	s15, [sp, #96]
  480818:	edcd7a16 	fsts	s15, [sp, #88]
  48081c:	edcd7a17 	fsts	s15, [sp, #92]
  480820:	e5931924 	ldr	r1, [r3, #2340]
  480824:	e5930914 	ldr	r0, [r3, #2324]
  480828:	eb00b99f 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  48082c:	e3500000 	cmp	r0, #0	; 0x0
  480830:	0affff76 	beq	480610 <_ZN4Race8evaluateEv+0x384>
  480834:	e5953004 	ldr	r3, [r5, #4]
  480838:	e1a0100a 	mov	r1, sl
  48083c:	e1a00003 	mov	r0, r3
  480840:	e5933000 	ldr	r3, [r3]
  480844:	e1a0e00f 	mov	lr, pc
  480848:	e593f07c 	ldr	pc, [r3, #124]
  48084c:	e5953004 	ldr	r3, [r5, #4]
  480850:	e3a01000 	mov	r1, #0	; 0x0
  480854:	e5933024 	ldr	r3, [r3, #36]
  480858:	e1a00003 	mov	r0, r3
  48085c:	e5933000 	ldr	r3, [r3]
  480860:	e1a0e00f 	mov	lr, pc
  480864:	e593f054 	ldr	pc, [r3, #84]
  480868:	e59f3078 	ldr	r3, [pc, #120]	; 4808e8 <_ZN4Race8evaluateEv+0x65c>
  48086c:	e5951008 	ldr	r1, [r5, #8]
  480870:	e7940003 	ldr	r0, [r4, r3]
  480874:	eb0579c5 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  480878:	e5953008 	ldr	r3, [r5, #8]
  48087c:	e1a0100a 	mov	r1, sl
  480880:	e1a00003 	mov	r0, r3
  480884:	e5933000 	ldr	r3, [r3]
  480888:	e1a0e00f 	mov	lr, pc
  48088c:	e593f07c 	ldr	pc, [r3, #124]
  480890:	e3a01001 	mov	r1, #1	; 0x1
  480894:	e1a02001 	mov	r2, r1
  480898:	e5950008 	ldr	r0, [r5, #8]
  48089c:	ebfe7f19 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4808a0:	e3a02001 	mov	r2, #1	; 0x1
  4808a4:	e3a01000 	mov	r1, #0	; 0x0
  4808a8:	e5950004 	ldr	r0, [r5, #4]
  4808ac:	ebfe7f15 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  4808b0:	ebfc4055 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4808b4:	e5951008 	ldr	r1, [r5, #8]
  4808b8:	ebff5411 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  4808bc:	ebfc4052 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4808c0:	e5951004 	ldr	r1, [r5, #4]
  4808c4:	ebff5434 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  4808c8:	eaffff50 	b	480610 <_ZN4Race8evaluateEv+0x384>
  4808cc:	00000000 	.word	0x00000000
  4808d0:	00a05204 	.word	0x00a05204
  4808d4:	00004038 	.word	0x00004038
  4808d8:	00003748 	.word	0x00003748
  4808dc:	008b8664 	.word	0x008b8664
  4808e0:	00000700 	.word	0x00000700
  4808e4:	008b837c 	.word	0x008b837c
  4808e8:	00003600 	.word	0x00003600
  4808ec:	e51f300c 	ldr	r3, [pc, #-12]	; 4808e8 <_ZN4Race8evaluateEv+0x65c>
  4808f0:	e3a02001 	mov	r2, #1	; 0x1
  4808f4:	e5951004 	ldr	r1, [r5, #4]
  4808f8:	e7947003 	ldr	r7, [r4, r3]
  4808fc:	e1a00007 	mov	r0, r7
  480900:	eb0579cb 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  480904:	e1a00005 	mov	r0, r5
  480908:	e1a0100a 	mov	r1, sl
  48090c:	ebfffd40 	bl	47fe14 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE>
  480910:	e1a00007 	mov	r0, r7
  480914:	e5951004 	ldr	r1, [r5, #4]
  480918:	eb05799c 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  48091c:	e5953004 	ldr	r3, [r5, #4]
  480920:	e1a0100a 	mov	r1, sl
  480924:	e1a00003 	mov	r0, r3
  480928:	e5933000 	ldr	r3, [r3]
  48092c:	e1a0e00f 	mov	lr, pc
  480930:	e593f07c 	ldr	pc, [r3, #124]
  480934:	eaffff35 	b	480610 <_ZN4Race8evaluateEv+0x384>
  480938:	ebfbc03b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
