/* _ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE
 * GS3DStuff::drawShape(b2Fixture*, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28218
 * Address: 0x003b22d4  Size: 0x768
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 28218
 * Status: analysis listing
 */

003b22d4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE>:
  3b22d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b22d8:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3b22dc:	e24ddf4d 	sub	sp, sp, #308	; 0x134
  3b22e0:	e59f443c 	ldr	r4, [pc, #1084]	; 3b2724 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x450>
  3b22e4:	e1a09000 	mov	r9, r0
  3b22e8:	e58d1024 	str	r1, [sp, #36]
  3b22ec:	ebff7cb5 	bl	3915c8 <_Z14GetVideoDriverv>
  3b22f0:	e59f3430 	ldr	r3, [pc, #1072]	; 3b2728 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x454>
  3b22f4:	e08f4004 	add	r4, pc, r4
  3b22f8:	e5995020 	ldr	r5, [r9, #32]
  3b22fc:	e7943003 	ldr	r3, [r4, r3]
  3b2300:	e5d33000 	ldrb	r3, [r3]
  3b2304:	e3530000 	cmp	r3, #0	; 0x0
  3b2308:	0a000007 	beq	3b232c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x58>
  3b230c:	e5996024 	ldr	r6, [r9, #36]
  3b2310:	e5963004 	ldr	r3, [r6, #4]
  3b2314:	e3530001 	cmp	r3, #1	; 0x1
  3b2318:	0a000024 	beq	3b23b0 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0xdc>
  3b231c:	e3530002 	cmp	r3, #2	; 0x2
  3b2320:	0a000105 	beq	3b273c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x468>
  3b2324:	e3530000 	cmp	r3, #0	; 0x0
  3b2328:	0a0000d3 	beq	3b267c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x3a8>
  3b232c:	e59f33f8 	ldr	r3, [pc, #1016]	; 3b272c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x458>
  3b2330:	e7943003 	ldr	r3, [r4, r3]
  3b2334:	e5d33000 	ldrb	r3, [r3]
  3b2338:	e3530000 	cmp	r3, #0	; 0x0
  3b233c:	0a000006 	beq	3b235c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x88>
  3b2340:	e3a01000 	mov	r1, #0	; 0x0
  3b2344:	e1a00009 	mov	r0, r9
  3b2348:	e7c7101f 	bfc	r1, #0, #8
  3b234c:	e7cf141f 	bfc	r1, #8, #8
  3b2350:	e38118ff 	orr	r1, r1, #16711680	; 0xff0000
  3b2354:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  3b2358:	eb0001b7 	bl	3b2a3c <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE>
  3b235c:	e59f33cc 	ldr	r3, [pc, #972]	; 3b2730 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x45c>
  3b2360:	e7943003 	ldr	r3, [r4, r3]
  3b2364:	e5d33000 	ldrb	r3, [r3]
  3b2368:	e3530000 	cmp	r3, #0	; 0x0
  3b236c:	0a00000c 	beq	3b23a4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0xd0>
  3b2370:	e59f33bc 	ldr	r3, [pc, #956]	; 3b2734 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x460>
  3b2374:	e1a00009 	mov	r0, r9
  3b2378:	e7943003 	ldr	r3, [r4, r3]
  3b237c:	e5931000 	ldr	r1, [r3]
  3b2380:	e2811a19 	add	r1, r1, #102400	; 0x19000
  3b2384:	e2811f76 	add	r1, r1, #472	; 0x1d8
  3b2388:	eb16e58f 	bl	96b9cc <_ZN9b2Fixture10GetFatAABBEP12b2BroadPhase>
  3b238c:	e3a01000 	mov	r1, #0	; 0x0
  3b2390:	e7c7101f 	bfc	r1, #0, #8
  3b2394:	e3811cff 	orr	r1, r1, #65280	; 0xff00
  3b2398:	e7d7181f 	bfc	r1, #16, #8
  3b239c:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  3b23a0:	eb0001a5 	bl	3b2a3c <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE>
  3b23a4:	e28ddf4d 	add	sp, sp, #308	; 0x134
  3b23a8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3b23ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b23b0:	e5961074 	ldr	r1, [r6, #116]
  3b23b4:	e3510000 	cmp	r1, #0	; 0x0
  3b23b8:	e58d1000 	str	r1, [sp]
  3b23bc:	da00001d 	ble	3b2438 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x164>
  3b23c0:	e1a0c181 	lsl	ip, r1, #3
  3b23c4:	e1a02006 	mov	r2, r6
  3b23c8:	e3a03000 	mov	r3, #0	; 0x0
  3b23cc:	e28d102c 	add	r1, sp, #44	; 0x2c
  3b23d0:	ed953a03 	flds	s6, [r5, #12]
  3b23d4:	edd53a05 	flds	s7, [r5, #20]
  3b23d8:	ed954a07 	flds	s8, [r5, #28]
  3b23dc:	edd54a04 	flds	s9, [r5, #16]
  3b23e0:	ed955a06 	flds	s10, [r5, #24]
  3b23e4:	edd55a08 	flds	s11, [r5, #32]
  3b23e8:	ed9f6ad2 	flds	s12, [pc, #840]
  3b23ec:	eef02a64 	fcpys	s5, s9
  3b23f0:	edd27a05 	flds	s15, [r2, #20]
  3b23f4:	edd26a06 	flds	s13, [r2, #24]
  3b23f8:	e0810003 	add	r0, r1, r3
  3b23fc:	e2822008 	add	r2, r2, #8	; 0x8
  3b2400:	eeb07a43 	fcpys	s14, s6
  3b2404:	ee472a85 	fmacs	s5, s15, s10
  3b2408:	ee077aa3 	fmacs	s14, s15, s7
  3b240c:	eef07a62 	fcpys	s15, s5
  3b2410:	ee067a84 	fmacs	s14, s13, s8
  3b2414:	ee467aa5 	fmacs	s15, s13, s11
  3b2418:	ee277a06 	fmuls	s14, s14, s12
  3b241c:	ee677a86 	fmuls	s15, s15, s12
  3b2420:	ee17aa10 	fmrs	sl, s14
  3b2424:	e781a003 	str	sl, [r1, r3]
  3b2428:	e2833008 	add	r3, r3, #8	; 0x8
  3b242c:	e153000c 	cmp	r3, ip
  3b2430:	edc07a01 	fsts	s15, [r0, #4]
  3b2434:	1affffec 	bne	3b23ec <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x118>
  3b2438:	e59dc000 	ldr	ip, [sp]
  3b243c:	e24cc001 	sub	ip, ip, #1	; 0x1
  3b2440:	e58dc014 	str	ip, [sp, #20]
  3b2444:	e35c0000 	cmp	ip, #0	; 0x0
  3b2448:	da000051 	ble	3b2594 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x2c0>
  3b244c:	e59d1000 	ldr	r1, [sp]
  3b2450:	e28dc02c 	add	ip, sp, #44	; 0x2c
  3b2454:	e3a03000 	mov	r3, #0	; 0x0
  3b2458:	e58d901c 	str	r9, [sp, #28]
  3b245c:	e59d9014 	ldr	r9, [sp, #20]
  3b2460:	e1a0a006 	mov	sl, r6
  3b2464:	e086b101 	add	fp, r6, r1, lsl #2
  3b2468:	e58d6018 	str	r6, [sp, #24]
  3b246c:	e58d4020 	str	r4, [sp, #32]
  3b2470:	e28bb054 	add	fp, fp, #84	; 0x54
  3b2474:	e1a06003 	mov	r6, r3
  3b2478:	e1a0400c 	mov	r4, ip
  3b247c:	e28d2f49 	add	r2, sp, #292	; 0x124
  3b2480:	e28d1f46 	add	r1, sp, #280	; 0x118
  3b2484:	e58d2010 	str	r2, [sp, #16]
  3b2488:	eddd9a0b 	flds	s19, [sp, #44]
  3b248c:	e58d100c 	str	r1, [sp, #12]
  3b2490:	e28d2f43 	add	r2, sp, #268	; 0x10c
  3b2494:	e28d1c01 	add	r1, sp, #256	; 0x100
  3b2498:	ed9daa0c 	flds	s20, [sp, #48]
  3b249c:	e58d2008 	str	r2, [sp, #8]
  3b24a0:	ed9f8aa4 	flds	s16, [pc, #656]
  3b24a4:	e58d1004 	str	r1, [sp, #4]
  3b24a8:	edda7a15 	flds	s15, [sl, #84]
  3b24ac:	ed957a09 	flds	s14, [r5, #36]
  3b24b0:	ee777a27 	fadds	s15, s14, s15
  3b24b4:	edcd9a49 	fsts	s19, [sp, #292]
  3b24b8:	ed8daa4a 	fsts	s20, [sp, #296]
  3b24bc:	e1e07827 	mvn	r7, r7, lsr #16
  3b24c0:	e59d0010 	ldr	r0, [sp, #16]
  3b24c4:	e1e08828 	mvn	r8, r8, lsr #16
  3b24c8:	e1e07807 	mvn	r7, r7, lsl #16
  3b24cc:	e59d100c 	ldr	r1, [sp, #12]
  3b24d0:	e7d7781f 	bfc	r7, #16, #8
  3b24d4:	e59d2024 	ldr	r2, [sp, #36]
  3b24d8:	e38774ff 	orr	r7, r7, #-16777216	; 0xff000000
  3b24dc:	e1e08808 	mvn	r8, r8, lsl #16
  3b24e0:	e1a03007 	mov	r3, r7
  3b24e4:	e7d7881f 	bfc	r8, #16, #8
  3b24e8:	e38884ff 	orr	r8, r8, #-16777216	; 0xff000000
  3b24ec:	e2866001 	add	r6, r6, #1	; 0x1
  3b24f0:	ee677a88 	fmuls	s15, s15, s16
  3b24f4:	edcd7a4b 	fsts	s15, [sp, #300]
  3b24f8:	edda7a16 	flds	s15, [sl, #88]
  3b24fc:	ed957a09 	flds	s14, [r5, #36]
  3b2500:	ee777a27 	fadds	s15, s14, s15
  3b2504:	edd48a02 	flds	s17, [r4, #8]
  3b2508:	ed949a03 	flds	s18, [r4, #12]
  3b250c:	edcd8a46 	fsts	s17, [sp, #280]
  3b2510:	ed8d9a47 	fsts	s18, [sp, #284]
  3b2514:	e28aa004 	add	sl, sl, #4	; 0x4
  3b2518:	e2844008 	add	r4, r4, #8	; 0x8
  3b251c:	ee677a88 	fmuls	s15, s15, s16
  3b2520:	edcd7a48 	fsts	s15, [sp, #288]
  3b2524:	eb0003db 	bl	3b3498 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_>
  3b2528:	eddb7a00 	flds	s15, [fp]
  3b252c:	ed957a09 	flds	s14, [r5, #36]
  3b2530:	ee777a27 	fadds	s15, s14, s15
  3b2534:	edcd9a43 	fsts	s19, [sp, #268]
  3b2538:	ed8daa44 	fsts	s20, [sp, #272]
  3b253c:	e28bb004 	add	fp, fp, #4	; 0x4
  3b2540:	e59d0008 	ldr	r0, [sp, #8]
  3b2544:	e1a03008 	mov	r3, r8
  3b2548:	e59d1004 	ldr	r1, [sp, #4]
  3b254c:	e59d2024 	ldr	r2, [sp, #36]
  3b2550:	ee677a88 	fmuls	s15, s15, s16
  3b2554:	edcd7a45 	fsts	s15, [sp, #276]
  3b2558:	ed957a09 	flds	s14, [r5, #36]
  3b255c:	eddb7a00 	flds	s15, [fp]
  3b2560:	ee777a27 	fadds	s15, s14, s15
  3b2564:	edcd8a40 	fsts	s17, [sp, #256]
  3b2568:	ed8d9a41 	fsts	s18, [sp, #260]
  3b256c:	ee677a88 	fmuls	s15, s15, s16
  3b2570:	edcd7a42 	fsts	s15, [sp, #264]
  3b2574:	eb0003c7 	bl	3b3498 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_>
  3b2578:	e1590006 	cmp	r9, r6
  3b257c:	eeb0aa49 	fcpys	s20, s18
  3b2580:	eef09a68 	fcpys	s19, s17
  3b2584:	caffffc7 	bgt	3b24a8 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x1d4>
  3b2588:	e59d6018 	ldr	r6, [sp, #24]
  3b258c:	e59d901c 	ldr	r9, [sp, #28]
  3b2590:	e59d4020 	ldr	r4, [sp, #32]
  3b2594:	e59d1000 	ldr	r1, [sp]
  3b2598:	e3510002 	cmp	r1, #2	; 0x2
  3b259c:	daffff62 	ble	3b232c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x58>
  3b25a0:	e59d2014 	ldr	r2, [sp, #20]
  3b25a4:	ed957a09 	flds	s14, [r5, #36]
  3b25a8:	ed9f8a62 	flds	s16, [pc, #392]
  3b25ac:	e28dae13 	add	sl, sp, #304	; 0x130
  3b25b0:	e28d00f4 	add	r0, sp, #244	; 0xf4
  3b25b4:	e28d10e8 	add	r1, sp, #232	; 0xe8
  3b25b8:	e0863102 	add	r3, r6, r2, lsl #2
  3b25bc:	edd37a15 	flds	s15, [r3, #84]
  3b25c0:	ee777a27 	fadds	s15, s14, s15
  3b25c4:	e08a3182 	add	r3, sl, r2, lsl #3
  3b25c8:	ed139a40 	flds	s18, [r3, #-256]
  3b25cc:	ed538a41 	flds	s17, [r3, #-260]
  3b25d0:	ed8d9a3e 	fsts	s18, [sp, #248]
  3b25d4:	edcd8a3d 	fsts	s17, [sp, #244]
  3b25d8:	e30f3fff 	movw	r3, #65535	; 0xffff
  3b25dc:	e59d2024 	ldr	r2, [sp, #36]
  3b25e0:	e7d7381f 	bfc	r3, #16, #8
  3b25e4:	eddd9a0b 	flds	s19, [sp, #44]
  3b25e8:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  3b25ec:	ed9daa0c 	flds	s20, [sp, #48]
  3b25f0:	ee677a88 	fmuls	s15, s15, s16
  3b25f4:	edcd7a3f 	fsts	s15, [sp, #252]
  3b25f8:	ed957a09 	flds	s14, [r5, #36]
  3b25fc:	edd67a15 	flds	s15, [r6, #84]
  3b2600:	ee777a27 	fadds	s15, s14, s15
  3b2604:	edcd9a3a 	fsts	s19, [sp, #232]
  3b2608:	ed8daa3b 	fsts	s20, [sp, #236]
  3b260c:	ee677a88 	fmuls	s15, s15, s16
  3b2610:	edcd7a3c 	fsts	s15, [sp, #240]
  3b2614:	eb00039f 	bl	3b3498 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_>
  3b2618:	e59dc000 	ldr	ip, [sp]
  3b261c:	ed957a09 	flds	s14, [r5, #36]
  3b2620:	e28d00dc 	add	r0, sp, #220	; 0xdc
  3b2624:	e28d10d0 	add	r1, sp, #208	; 0xd0
  3b2628:	e59d2024 	ldr	r2, [sp, #36]
  3b262c:	e086318c 	add	r3, r6, ip, lsl #3
  3b2630:	edd37a14 	flds	s15, [r3, #80]
  3b2634:	ee777a27 	fadds	s15, s14, s15
  3b2638:	edcd8a37 	fsts	s17, [sp, #220]
  3b263c:	ed8d9a38 	fsts	s18, [sp, #224]
  3b2640:	e086610c 	add	r6, r6, ip, lsl #2
  3b2644:	e30f3fff 	movw	r3, #65535	; 0xffff
  3b2648:	e7d7381f 	bfc	r3, #16, #8
  3b264c:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  3b2650:	ee677a88 	fmuls	s15, s15, s16
  3b2654:	edcd7a39 	fsts	s15, [sp, #228]
  3b2658:	ed957a09 	flds	s14, [r5, #36]
  3b265c:	edd67a15 	flds	s15, [r6, #84]
  3b2660:	ee777a27 	fadds	s15, s14, s15
  3b2664:	edcd9a34 	fsts	s19, [sp, #208]
  3b2668:	ed8daa35 	fsts	s20, [sp, #212]
  3b266c:	ee677a88 	fmuls	s15, s15, s16
  3b2670:	edcd7a36 	fsts	s15, [sp, #216]
  3b2674:	eb000387 	bl	3b3498 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorES7_>
  3b2678:	eaffff2b 	b	3b232c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x58>
  3b267c:	ed966a03 	flds	s12, [r6, #12]
  3b2680:	edd57a06 	flds	s15, [r5, #24]
  3b2684:	ed957a04 	flds	s14, [r5, #16]
  3b2688:	ed953a05 	flds	s6, [r5, #20]
  3b268c:	ee067a27 	fmacs	s14, s12, s15
  3b2690:	edd57a03 	flds	s15, [r5, #12]
  3b2694:	edd66a04 	flds	s13, [r6, #16]
  3b2698:	ed954a08 	flds	s8, [r5, #32]
  3b269c:	edd53a07 	flds	s7, [r5, #28]
  3b26a0:	edd54a09 	flds	s9, [r5, #36]
  3b26a4:	ed965a06 	flds	s10, [r6, #24]
  3b26a8:	edd65a02 	flds	s11, [r6, #8]
  3b26ac:	eddf8a21 	flds	s17, [pc, #132]
  3b26b0:	e28d80c4 	add	r8, sp, #196	; 0xc4
  3b26b4:	e28d7024 	add	r7, sp, #36	; 0x24
  3b26b8:	e1a00008 	mov	r0, r8
  3b26bc:	e1a03007 	mov	r3, r7
  3b26c0:	e3a02024 	mov	r2, #36	; 0x24
  3b26c4:	ee467a03 	fmacs	s15, s12, s6
  3b26c8:	ee067a84 	fmacs	s14, s13, s8
  3b26cc:	ee467aa3 	fmacs	s15, s13, s7
  3b26d0:	ee346a85 	fadds	s12, s9, s10
  3b26d4:	ee258aa8 	fmuls	s16, s11, s17
  3b26d8:	ee676a28 	fmuls	s13, s14, s17
  3b26dc:	ee181a10 	fmrs	r1, s16
  3b26e0:	ee267a28 	fmuls	s14, s12, s17
  3b26e4:	edcd6a32 	fsts	s13, [sp, #200]
  3b26e8:	ee677aa8 	fmuls	s15, s15, s17
  3b26ec:	ed8d7a33 	fsts	s14, [sp, #204]
  3b26f0:	edcd7a31 	fsts	s15, [sp, #196]
  3b26f4:	eb000210 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3b26f8:	ed957a09 	flds	s14, [r5, #36]
  3b26fc:	edd67a05 	flds	s15, [r6, #20]
  3b2700:	ee777a27 	fadds	s15, s14, s15
  3b2704:	e1a00008 	mov	r0, r8
  3b2708:	ee181a10 	fmrs	r1, s16
  3b270c:	e1a03007 	mov	r3, r7
  3b2710:	e3a02024 	mov	r2, #36	; 0x24
  3b2714:	ee677aa8 	fmuls	s15, s15, s17
  3b2718:	edcd7a33 	fsts	s15, [sp, #204]
  3b271c:	eb000206 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3b2720:	eaffff01 	b	3b232c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x58>
  3b2724:	00ad31b0 	.word	0x00ad31b0
  3b2728:	00001138 	.word	0x00001138
  3b272c:	00004768 	.word	0x00004768
  3b2730:	00003e18 	.word	0x00003e18
  3b2734:	0000192c 	.word	0x0000192c
  3b2738:	42c80000 	.word	0x42c80000
  3b273c:	edd57a03 	flds	s15, [r5, #12]
  3b2740:	eef02a67 	fcpys	s5, s15
  3b2744:	edd54a05 	flds	s9, [r5, #20]
  3b2748:	edd66a03 	flds	s13, [r6, #12]
  3b274c:	ed957a04 	flds	s14, [r5, #16]
  3b2750:	ed954a06 	flds	s8, [r5, #24]
  3b2754:	edd55a07 	flds	s11, [r5, #28]
  3b2758:	ed955a08 	flds	s10, [r5, #32]
  3b275c:	ee462aa4 	fmacs	s5, s13, s9
  3b2760:	edd63a04 	flds	s7, [r6, #16]
  3b2764:	ed1f8a0d 	flds	s16, [pc, #-52]
  3b2768:	e28d8024 	add	r8, sp, #36	; 0x24
  3b276c:	e28da0b8 	add	sl, sp, #184	; 0xb8
  3b2770:	e1a03008 	mov	r3, r8
  3b2774:	e1a0000a 	mov	r0, sl
  3b2778:	e3a02024 	mov	r2, #36	; 0x24
  3b277c:	e28d70ac 	add	r7, sp, #172	; 0xac
  3b2780:	eeb06a47 	fcpys	s12, s14
  3b2784:	ee066a84 	fmacs	s12, s13, s8
  3b2788:	eef06a62 	fcpys	s13, s5
  3b278c:	ee036a85 	fmacs	s12, s7, s10
  3b2790:	ee436aa5 	fmacs	s13, s7, s11
  3b2794:	ee269a08 	fmuls	s18, s12, s16
  3b2798:	ee668a88 	fmuls	s17, s13, s16
  3b279c:	ed8d9a0c 	fsts	s18, [sp, #48]
  3b27a0:	edcd8a0b 	fsts	s17, [sp, #44]
  3b27a4:	ed966a05 	flds	s12, [r6, #20]
  3b27a8:	ee067a04 	fmacs	s14, s12, s8
  3b27ac:	edd66a06 	flds	s13, [r6, #24]
  3b27b0:	ee467a24 	fmacs	s15, s12, s9
  3b27b4:	ee067a85 	fmacs	s14, s13, s10
  3b27b8:	ee467aa5 	fmacs	s15, s13, s11
  3b27bc:	ee679a08 	fmuls	s19, s14, s16
  3b27c0:	ee677a88 	fmuls	s15, s15, s16
  3b27c4:	edcd9a0e 	fsts	s19, [sp, #56]
  3b27c8:	edcd7a0d 	fsts	s15, [sp, #52]
  3b27cc:	ed957a09 	flds	s14, [r5, #36]
  3b27d0:	edd67a07 	flds	s15, [r6, #28]
  3b27d4:	ee777a27 	fadds	s15, s14, s15
  3b27d8:	ed967a02 	flds	s14, [r6, #8]
  3b27dc:	edcd8a2e 	fsts	s17, [sp, #184]
  3b27e0:	ed8d9a2f 	fsts	s18, [sp, #188]
  3b27e4:	ee27aa08 	fmuls	s20, s14, s16
  3b27e8:	ee677a88 	fmuls	s15, s15, s16
  3b27ec:	ee1a1a10 	fmrs	r1, s20
  3b27f0:	edcd7a30 	fsts	s15, [sp, #192]
  3b27f4:	eb0001d0 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3b27f8:	ed957a09 	flds	s14, [r5, #36]
  3b27fc:	edd67a08 	flds	s15, [r6, #32]
  3b2800:	ee777a27 	fadds	s15, s14, s15
  3b2804:	e1a03008 	mov	r3, r8
  3b2808:	ee1a1a10 	fmrs	r1, s20
  3b280c:	e3a02024 	mov	r2, #36	; 0x24
  3b2810:	e1a00007 	mov	r0, r7
  3b2814:	edddaa0d 	flds	s21, [sp, #52]
  3b2818:	edcd9a2c 	fsts	s19, [sp, #176]
  3b281c:	edcdaa2b 	fsts	s21, [sp, #172]
  3b2820:	ee677a88 	fmuls	s15, s15, s16
  3b2824:	edcd7a2d 	fsts	s15, [sp, #180]
  3b2828:	eb0001c3 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3b282c:	ee797a69 	fsubs	s15, s18, s19
  3b2830:	e28d00c4 	add	r0, sp, #196	; 0xc4
  3b2834:	ee387aea 	fsubs	s14, s17, s21
  3b2838:	eef17a67 	fnegs	s15, s15
  3b283c:	ed8d7a32 	fsts	s14, [sp, #200]
  3b2840:	edcd7a31 	fsts	s15, [sp, #196]
  3b2844:	ebff5cb8 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  3b2848:	eddd7a31 	flds	s15, [sp, #196]
  3b284c:	ee2a7a27 	fmuls	s14, s20, s15
  3b2850:	eddd7a32 	flds	s15, [sp, #200]
  3b2854:	e28d00a0 	add	r0, sp, #160	; 0xa0
  3b2858:	e28d1094 	add	r1, sp, #148	; 0x94
  3b285c:	e59d2024 	ldr	r2, [sp, #36]
  3b2860:	ee6a7a27 	fmuls	s15, s20, s15
  3b2864:	ed8d7a31 	fsts	s14, [sp, #196]
  3b2868:	edcd7a32 	fsts	s15, [sp, #200]
  3b286c:	ed956a09 	flds	s12, [r5, #36]
  3b2870:	edd66a07 	flds	s13, [r6, #28]
  3b2874:	ee766a26 	fadds	s13, s12, s13
  3b2878:	ee666a88 	fmuls	s13, s13, s16
  3b287c:	ee386a87 	fadds	s12, s17, s14
  3b2880:	edcd6a2a 	fsts	s13, [sp, #168]
  3b2884:	ee796a27 	fadds	s13, s18, s15
  3b2888:	ed8d6a28 	fsts	s12, [sp, #160]
  3b288c:	edcd6a29 	fsts	s13, [sp, #164]
  3b2890:	ed956a09 	flds	s12, [r5, #36]
  3b2894:	edd66a08 	flds	s13, [r6, #32]
  3b2898:	ee766a26 	fadds	s13, s12, s13
  3b289c:	ee666a88 	fmuls	s13, s13, s16
  3b28a0:	ee3a7a87 	fadds	s14, s21, s14
  3b28a4:	edcd6a27 	fsts	s13, [sp, #156]
  3b28a8:	ee797aa7 	fadds	s15, s19, s15
  3b28ac:	ed8d7a25 	fsts	s14, [sp, #148]
  3b28b0:	edcd7a26 	fsts	s15, [sp, #152]
  3b28b4:	eb0002d2 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b28b8:	edd67a07 	flds	s15, [r6, #28]
  3b28bc:	edd56a09 	flds	s13, [r5, #36]
  3b28c0:	ee766aa7 	fadds	s13, s13, s15
  3b28c4:	ed9d7a31 	flds	s14, [sp, #196]
  3b28c8:	eddd7a32 	flds	s15, [sp, #200]
  3b28cc:	e28d0088 	add	r0, sp, #136	; 0x88
  3b28d0:	e28d107c 	add	r1, sp, #124	; 0x7c
  3b28d4:	e59d2024 	ldr	r2, [sp, #36]
  3b28d8:	ee666a88 	fmuls	s13, s13, s16
  3b28dc:	ee386ac7 	fsubs	s12, s17, s14
  3b28e0:	edcd6a24 	fsts	s13, [sp, #144]
  3b28e4:	ee796a67 	fsubs	s13, s18, s15
  3b28e8:	ed8d6a22 	fsts	s12, [sp, #136]
  3b28ec:	edcd6a23 	fsts	s13, [sp, #140]
  3b28f0:	ed956a09 	flds	s12, [r5, #36]
  3b28f4:	edd66a08 	flds	s13, [r6, #32]
  3b28f8:	ee766a26 	fadds	s13, s12, s13
  3b28fc:	ee666a88 	fmuls	s13, s13, s16
  3b2900:	ee3a7ac7 	fsubs	s14, s21, s14
  3b2904:	edcd6a21 	fsts	s13, [sp, #132]
  3b2908:	ee797ae7 	fsubs	s15, s19, s15
  3b290c:	ed8d7a1f 	fsts	s14, [sp, #124]
  3b2910:	edcd7a20 	fsts	s15, [sp, #128]
  3b2914:	eb0002ba 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2918:	ed957a09 	flds	s14, [r5, #36]
  3b291c:	edd67a09 	flds	s15, [r6, #36]
  3b2920:	ee777a27 	fadds	s15, s14, s15
  3b2924:	e1a0000a 	mov	r0, sl
  3b2928:	ee1a1a10 	fmrs	r1, s20
  3b292c:	e1a03008 	mov	r3, r8
  3b2930:	e3a02024 	mov	r2, #36	; 0x24
  3b2934:	edcd8a2e 	fsts	s17, [sp, #184]
  3b2938:	ed8d9a2f 	fsts	s18, [sp, #188]
  3b293c:	ee677a88 	fmuls	s15, s15, s16
  3b2940:	edcd7a30 	fsts	s15, [sp, #192]
  3b2944:	eb00017c 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3b2948:	ed957a09 	flds	s14, [r5, #36]
  3b294c:	edd67a0a 	flds	s15, [r6, #40]
  3b2950:	ee777a27 	fadds	s15, s14, s15
  3b2954:	e1a00007 	mov	r0, r7
  3b2958:	ee1a1a10 	fmrs	r1, s20
  3b295c:	e1a03008 	mov	r3, r8
  3b2960:	e3a02024 	mov	r2, #36	; 0x24
  3b2964:	edcdaa2b 	fsts	s21, [sp, #172]
  3b2968:	edcd9a2c 	fsts	s19, [sp, #176]
  3b296c:	ee677a88 	fmuls	s15, s15, s16
  3b2970:	edcd7a2d 	fsts	s15, [sp, #180]
  3b2974:	eb000170 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  3b2978:	edd67a09 	flds	s15, [r6, #36]
  3b297c:	edd56a09 	flds	s13, [r5, #36]
  3b2980:	ee766aa7 	fadds	s13, s13, s15
  3b2984:	ed9d7a31 	flds	s14, [sp, #196]
  3b2988:	eddd7a32 	flds	s15, [sp, #200]
  3b298c:	e28d0070 	add	r0, sp, #112	; 0x70
  3b2990:	e28d1064 	add	r1, sp, #100	; 0x64
  3b2994:	e59d2024 	ldr	r2, [sp, #36]
  3b2998:	ee666a88 	fmuls	s13, s13, s16
  3b299c:	ee386a87 	fadds	s12, s17, s14
  3b29a0:	edcd6a1e 	fsts	s13, [sp, #120]
  3b29a4:	ee796a27 	fadds	s13, s18, s15
  3b29a8:	ed8d6a1c 	fsts	s12, [sp, #112]
  3b29ac:	edcd6a1d 	fsts	s13, [sp, #116]
  3b29b0:	ed956a09 	flds	s12, [r5, #36]
  3b29b4:	edd66a0a 	flds	s13, [r6, #40]
  3b29b8:	ee766a26 	fadds	s13, s12, s13
  3b29bc:	ee666a88 	fmuls	s13, s13, s16
  3b29c0:	ee3a7a87 	fadds	s14, s21, s14
  3b29c4:	edcd6a1b 	fsts	s13, [sp, #108]
  3b29c8:	ee777aa9 	fadds	s15, s15, s19
  3b29cc:	ed8d7a19 	fsts	s14, [sp, #100]
  3b29d0:	edcd7a1a 	fsts	s15, [sp, #104]
  3b29d4:	eb00028a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b29d8:	edd67a09 	flds	s15, [r6, #36]
  3b29dc:	edd56a09 	flds	s13, [r5, #36]
  3b29e0:	ee766aa7 	fadds	s13, s13, s15
  3b29e4:	ed9d7a31 	flds	s14, [sp, #196]
  3b29e8:	eddd7a32 	flds	s15, [sp, #200]
  3b29ec:	e28d0058 	add	r0, sp, #88	; 0x58
  3b29f0:	e28d104c 	add	r1, sp, #76	; 0x4c
  3b29f4:	e59d2024 	ldr	r2, [sp, #36]
  3b29f8:	ee666a88 	fmuls	s13, s13, s16
  3b29fc:	ee788ac7 	fsubs	s17, s17, s14
  3b2a00:	edcd6a18 	fsts	s13, [sp, #96]
  3b2a04:	ee399a67 	fsubs	s18, s18, s15
  3b2a08:	edcd8a16 	fsts	s17, [sp, #88]
  3b2a0c:	ed8d9a17 	fsts	s18, [sp, #92]
  3b2a10:	ed956a09 	flds	s12, [r5, #36]
  3b2a14:	edd66a0a 	flds	s13, [r6, #40]
  3b2a18:	ee766a26 	fadds	s13, s12, s13
  3b2a1c:	ee666a88 	fmuls	s13, s13, s16
  3b2a20:	ee7aaac7 	fsubs	s21, s21, s14
  3b2a24:	edcd6a15 	fsts	s13, [sp, #84]
  3b2a28:	ee799ae7 	fsubs	s19, s19, s15
  3b2a2c:	edcdaa13 	fsts	s21, [sp, #76]
  3b2a30:	edcd9a14 	fsts	s19, [sp, #80]
  3b2a34:	eb000272 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3b2a38:	eafffe3b 	b	3b232c <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE+0x58>
